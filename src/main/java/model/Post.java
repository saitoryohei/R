package model;
import java.io.Serializable;

public class Post implements Serializable {
    private String date;    // 日付
    private String content; // 内容

    public Post() {}
    public Post(String date, String content) {
        this.date = date;
        this.content = content;
    }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }
    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }
}