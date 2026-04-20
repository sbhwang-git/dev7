
################### PrivacyDB ########################
export PDB_EOC_HOME=/home/pdbeoc/privacydb/eoc_2.1.0.44_007
export PDB_LOG_AGENT_HOME=$PDB_EOC_HOME/LogAgent
export LD_LIBRARY_PATH=$PDB_EOC_HOME/lib:$LD_LIBRARY_PATH
export KS_CM_PATH=/home/pdbeoc/privacydb/eoc_2.1.0.44_007/lib/libKeySharpCrypto.so

export PATH=$PATH:$PDB_EOC_HOME/lib:$PDB_LOG_AGENT_HOME
alias ..=". ~/.bash_profile"
alias ...="vi ~/.bash_profile"
alias ss="sqlplus / as sysdba"
alias pdb="sqlplus PDB_ACCT/PDB_ACCT"
alias pdb2="sqlplus PDB_ACCT/PDB_ACCT@orcl"
