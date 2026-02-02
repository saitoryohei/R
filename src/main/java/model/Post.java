package model;
import java.io.Serializable;

public class Post implements Serializable {
	private int id;
	private String content; // 内容
    private String date;    // 日付
 

    public Post() {}
    public Post(int id, String content, String date) {
        this.id = id;
        this.content = content;
        this.date = date;
    }

    public int getId() { return id; }
    public String getContent() { return content; }
    public String getDate() { return date; }
}