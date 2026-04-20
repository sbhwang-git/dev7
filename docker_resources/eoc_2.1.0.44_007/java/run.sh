rm -rf ./*.class
javac -classpath .:/home/pdb/privacydb/eoc/jar/privacy.jar pCryptoTest.java
#java -classpath .:/home/pdb/privacydb/eoc/jar/privacy.jar -Djava.library.path=.:/home/pdb/privacydb/eoc/lib pCryptoTest
java -classpath .:/home/pdb/privacydb/eoc/jar/privacy.jar  pCryptoTest
