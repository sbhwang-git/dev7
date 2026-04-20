<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<style>
    .alrgy-wrap { max-width: 800px; margin: 0 auto; padding: 20px; font-family: '맑은 고딕', sans-serif; }
    .alrgy-wrap h2 { font-size: 20px; font-weight: bold; border-bottom: 2px solid #2c6fad; padding-bottom: 8px; margin-bottom: 20px; }
    .upload-area {
        border: 2px dashed #aac4e0;
        border-radius: 8px;
        padding: 30px;
        text-align: center;
        background: #f5f9ff;
        cursor: pointer;
        transition: border-color 0.2s;
    }
    .upload-area:hover { border-color: #2c6fad; }
    .upload-area p { color: #666; margin: 8px 0 0; font-size: 13px; }
    #previewImg { max-width: 100%; max-height: 300px; display: none; margin: 16px auto 0; border-radius: 6px; border: 1px solid #dce6f0; }
    .btn-analyze {
        display: block; width: 100%; margin-top: 16px; padding: 12px;
        background: #2c6fad; color: #fff; border: none; border-radius: 6px;
        font-size: 15px; font-weight: bold; cursor: pointer;
    }
    .btn-analyze:hover { background: #1e5490; }
    .btn-analyze:disabled { background: #9ab8d4; cursor: not-allowed; }
    .result-area { margin-top: 28px; display: none; }
    .result-area h3 { font-size: 16px; font-weight: bold; margin-bottom: 12px; }
    .allergen-list { list-style: none; padding: 0; margin: 0; }
    .allergen-item {
        display: flex; align-items: center; gap: 10px;
        padding: 10px 14px; border-radius: 6px; margin-bottom: 8px;
        font-size: 14px;
    }
    .allergen-item.HIGH  { background: #fff0f0; border-left: 4px solid #e03e3e; }
    .allergen-item.MEDIUM{ background: #fff8e6; border-left: 4px solid #f5a623; }
    .allergen-item.LOW   { background: #f0fff4; border-left: 4px solid #2ecc71; }
    .risk-badge {
        font-size: 11px; font-weight: bold; padding: 2px 8px; border-radius: 10px;
        white-space: nowrap;
    }
    .risk-badge.HIGH   { background: #e03e3e; color: #fff; }
    .risk-badge.MEDIUM { background: #f5a623; color: #fff; }
    .risk-badge.LOW    { background: #2ecc71; color: #fff; }
    .warning-box {
        background: #fff0f0; border: 1px solid #e03e3e; border-radius: 6px;
        padding: 12px 16px; margin-bottom: 16px; display: none;
    }
    .warning-box strong { color: #e03e3e; font-size: 14px; }
    .safe-box {
        background: #f0fff4; border: 1px solid #2ecc71; border-radius: 6px;
        padding: 12px 16px; margin-bottom: 16px; display: none;
    }
    .safe-box strong { color: #27ae60; font-size: 14px; }
    .analysis-text {
        background: #f9f9f9; border: 1px solid #e0e0e0; border-radius: 6px;
        padding: 14px; font-size: 13px; line-height: 1.7; white-space: pre-wrap;
        margin-top: 12px;
    }
    .loading-overlay {
        display: none; text-align: center; padding: 30px 0;
    }
    .loading-overlay .spinner {
        width: 40px; height: 40px; margin: 0 auto 12px;
        border: 4px solid #dce6f0; border-top-color: #2c6fad;
        border-radius: 50%; animation: spin 0.8s linear infinite;
    }
    @keyframes spin { to { transform: rotate(360deg); } }
    .no-result-msg { color: #888; font-size: 14px; text-align: center; padding: 20px 0; }
</style>

<div class="alrgy-wrap">
    <h2>식단 사진 알레르기 탐지</h2>

    <!-- 이미지 업로드 영역 -->
    <div class="upload-area" id="uploadArea" onclick="document.getElementById('imageFile').click();">
        <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="#2c6fad" stroke-width="1.5">
            <rect x="3" y="3" width="18" height="18" rx="2"/><circle cx="8.5" cy="8.5" r="1.5"/>
            <polyline points="21 15 16 10 5 21"/>
        </svg>
        <p>식단 사진을 클릭하거나 드래그하여 업로드하세요</p>
        <p>JPG, PNG, GIF (최대 5MB)</p>
    </div>
    <input type="file" id="imageFile" name="imageFile" accept="image/*" style="display:none;" onchange="onFileSelected(this)">
    <img id="previewImg" alt="업로드된 식단 이미지 미리보기">

    <button class="btn-analyze" id="btnAnalyze" onclick="analyzeImage()" disabled>
        AI 알레르기 분석 시작
    </button>

    <!-- 로딩 -->
    <div class="loading-overlay" id="loadingOverlay">
        <div class="spinner"></div>
        <p style="color:#2c6fad; font-size:14px;">AI가 식단을 분석하고 있습니다...</p>
    </div>

    <!-- 결과 영역 -->
    <div class="result-area" id="resultArea">
        <div class="warning-box" id="warningBox">
            <strong>⚠ 고위험 알레르기 성분이 탐지되었습니다!</strong>
            <p id="warningDetail" style="margin:6px 0 0; font-size:13px; color:#666;"></p>
        </div>
        <div class="safe-box" id="safeBox">
            <strong>✔ 주요 알레르기 위험 성분이 탐지되지 않았습니다.</strong>
        </div>

        <h3>탐지된 알레르기 성분</h3>
        <ul class="allergen-list" id="allergenList"></ul>

        <h3 style="margin-top:20px;">AI 분석 전문</h3>
        <div class="analysis-text" id="analysisText"></div>
    </div>
</div>

<script>
    // 드래그앤드롭 지원
    (function() {
        var area = document.getElementById('uploadArea');
        area.addEventListener('dragover', function(e) {
            e.preventDefault();
            area.style.borderColor = '#2c6fad';
        });
        area.addEventListener('dragleave', function() {
            area.style.borderColor = '#aac4e0';
        });
        area.addEventListener('drop', function(e) {
            e.preventDefault();
            area.style.borderColor = '#aac4e0';
            var file = e.dataTransfer.files[0];
            if (file) setFile(file);
        });
    })();

    function onFileSelected(input) {
        if (input.files && input.files[0]) {
            setFile(input.files[0]);
        }
    }

    function setFile(file) {
        if (!file.type.startsWith('image/')) {
            alert('이미지 파일만 업로드 가능합니다.');
            return;
        }
        if (file.size > 5 * 1024 * 1024) {
            alert('파일 크기는 5MB 이하여야 합니다.');
            return;
        }

        // 파일 input에 세팅
        var dt = new DataTransfer();
        dt.items.add(file);
        document.getElementById('imageFile').files = dt.files;

        // 미리보기
        var reader = new FileReader();
        reader.onload = function(e) {
            var img = document.getElementById('previewImg');
            img.src = e.target.result;
            img.style.display = 'block';
        };
        reader.readAsDataURL(file);

        document.getElementById('btnAnalyze').disabled = false;
        document.getElementById('resultArea').style.display = 'none';
    }

    function analyzeImage() {
        var fileInput = document.getElementById('imageFile');
        if (!fileInput.files || !fileInput.files[0]) {
            alert('분석할 이미지를 먼저 업로드해 주세요.');
            return;
        }

        var ctx = '${ctx}';
        if (!ctx || ctx === '') {
            // 현재 URL에서 ctx 추출
            ctx = location.pathname.split('/')[1];
        }

        var formData = new FormData();
        formData.append('imageFile', fileInput.files[0]);

        document.getElementById('btnAnalyze').disabled = true;
        document.getElementById('loadingOverlay').style.display = 'block';
        document.getElementById('resultArea').style.display = 'none';

        $.ajax({
            url: '/' + ctx + '/test/alrgyDtct/analyzeImage.do',
            type: 'POST',
            data: formData,
            processData: false,
            contentType: false,
            success: function(data) {
                renderResult(data);
            },
            error: function(xhr) {
                alert('분석 중 오류가 발생했습니다. (' + xhr.status + ')');
            },
            complete: function() {
                document.getElementById('loadingOverlay').style.display = 'none';
                document.getElementById('btnAnalyze').disabled = false;
            }
        });
    }

    function renderResult(data) {
        var resultArea   = document.getElementById('resultArea');
        var allergenList = document.getElementById('allergenList');
        var warningBox   = document.getElementById('warningBox');
        var safeBox      = document.getElementById('safeBox');
        var analysisText = document.getElementById('analysisText');

        allergenList.innerHTML = '';
        warningBox.style.display = 'none';
        safeBox.style.display    = 'none';

        if (!data.success) {
            allergenList.innerHTML = '<li class="no-result-msg">' + (data.message || '분석에 실패했습니다.') + '</li>';
            resultArea.style.display = 'block';
            return;
        }

        var allergens = data.detectedAllergens || [];

        if (allergens.length === 0) {
            safeBox.style.display = 'block';
            allergenList.innerHTML = '<li class="no-result-msg">탐지된 알레르기 성분이 없습니다.</li>';
        } else {
            if (data.hasHighRisk) {
                var highItems = allergens.filter(function(a){ return a.riskLevel === 'HIGH'; })
                                        .map(function(a){ return a.name; }).join(', ');
                document.getElementById('warningDetail').textContent = '고위험 성분: ' + highItems;
                warningBox.style.display = 'block';
            } else {
                safeBox.style.display = 'block';
            }

            allergens.forEach(function(allergen) {
                var riskLabel = { HIGH: '고위험', MEDIUM: '주의', LOW: '낮음' }[allergen.riskLevel] || allergen.riskLevel;
                var li = document.createElement('li');
                li.className = 'allergen-item ' + allergen.riskLevel;
                li.innerHTML =
                    '<span class="risk-badge ' + allergen.riskLevel + '">' + riskLabel + '</span>' +
                    '<span>' + allergen.name + '</span>';
                allergenList.appendChild(li);
            });
        }

        analysisText.textContent = data.analysisText || '분석 결과 없음';
        resultArea.style.display = 'block';
    }
</script>
