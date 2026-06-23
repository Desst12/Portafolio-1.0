package com.zonajava.semana08.model;
import java.io.Serializable;
public class WordCounter implements Serializable {
    private String rawText;
    private int wordCount;
    private int charCount;
    private String avgWordLength;
    private String firstWord;
    private int firstWordLen;
    private String lastWord;
    private int lastWordLen;
    private String longestWord;
    private int longestWordLen;
    private int cleanedLength;
    private boolean processed;
    public WordCounter() {
        this.rawText = "";
        this.firstWord = "-";
        this.lastWord = "-";
        this.longestWord = "-";
        this.avgWordLength = "0.0";
        this.processed = false;
    }
    public void analyze(String inputText) {
        this.rawText = inputText == null ? "" : inputText;
        this.charCount = this.rawText.length();
        String cleanedText = this.rawText.trim().replaceAll("\\s+", " ");
        this.cleanedLength = cleanedText.length();
        
        String[] words = cleanedText.isEmpty() ? new String[0] : cleanedText.split(" ");
        this.wordCount = words.length;
        
        if (this.wordCount > 0) {
            this.firstWord = words[0];
            this.firstWordLen = this.firstWord.length();
            
            this.lastWord = words[this.wordCount - 1];
            this.lastWordLen = this.lastWord.length();
            
            this.longestWord = words[0];
            double totalWordLengths = 0;
            for (String w : words) {
                totalWordLengths += w.length();
                if (w.length() > this.longestWord.length()) {
                    this.longestWord = w;
                }
            }
            this.longestWordLen = this.longestWord.length();
            double avg = totalWordLengths / this.wordCount;
            this.avgWordLength = String.format(java.util.Locale.US, "%.1f", avg);
        } else {
            this.firstWord = "-";
            this.lastWord = "-";
            this.longestWord = "-";
            this.firstWordLen = 0;
            this.lastWordLen = 0;
            this.longestWordLen = 0;
            this.avgWordLength = "0.0";
        }
        this.processed = true;
    }
    public String getRawText() { return rawText; }
    public void setRawText(String rawText) { this.rawText = rawText; }
    public int getWordCount() { return wordCount; }
    public void setWordCount(int wordCount) { this.wordCount = wordCount; }
    public int getCharCount() { return charCount; }
    public void setCharCount(int charCount) { this.charCount = charCount; }
    public String getAvgWordLength() { return avgWordLength; }
    public void setAvgWordLength(String avgWordLength) { this.avgWordLength = avgWordLength; }
    public String getFirstWord() { return firstWord; }
    public void setFirstWord(String firstWord) { this.firstWord = firstWord; }
    public int getFirstWordLen() { return firstWordLen; }
    public void setFirstWordLen(int firstWordLen) { this.firstWordLen = firstWordLen; }
    public String getLastWord() { return lastWord; }
    public void setLastWord(String lastWord) { this.lastWord = lastWord; }
    public int getLastWordLen() { return lastWordLen; }
    public void setLastWordLen(int lastWordLen) { this.lastWordLen = lastWordLen; }
    public String getLongestWord() { return longestWord; }
    public void setLongestWord(String longestWord) { this.longestWord = longestWord; }
    public int getLongestWordLen() { return longestWordLen; }
    public void setLongestWordLen(int longestWordLen) { this.longestWordLen = longestWordLen; }
    public int getCleanedLength() { return cleanedLength; }
    public void setCleanedLength(int cleanedLength) { this.cleanedLength = cleanedLength; }
    public boolean isProcessed() { return processed; }
    public void setProcessed(boolean processed) { this.processed = processed; }
}