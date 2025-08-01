package models;

import java.util.List;

public class Product {
  private int id;
  private String name;
  private String imageUrl;
  private String description;
  private double price;
  private double discountedPrice;
  private List<String> sizes;
  private String category;
  private int stock;
  private String status;

  public Product() {
  }

  public Product(String name, String imageUrl, String description, double price, double discountedPrice, List<String> sizes, String category) {
    this.name = name;
    this.imageUrl = imageUrl;
    this.description = description;
    this.price = price;
    this.discountedPrice = discountedPrice;
    this.sizes = sizes;
    this.category = category;
    this.stock = 0;
    this.status = "active";
  }

  // Getters and Setters
  public int getId() {
    return id;
  }

  public void setId(int id) {
    this.id = id;
  }

  public String getName() {
    return name;
  }

  public void setName(String name) {
    this.name = name;
  }

  public String getImageUrl() {
    return imageUrl;
  }

  public void setImageUrl(String imageUrl) {
    this.imageUrl = imageUrl;
  }

  public String getDescription() {
    return description;
  }

  public void setDescription(String description) {
    this.description = description;
  }

  public double getPrice() {
    return price;
  }

  public void setPrice(double price) {
    this.price = price;
  }

  public double getDiscountedPrice() {
    return discountedPrice;
  }

  public void setDiscountedPrice(double discountedPrice) {
    this.discountedPrice = discountedPrice;
  }

  public List<String> getSizes() {
    return sizes;
  }

  public void setSizes(List<String> sizes) {
    this.sizes = sizes;
  }

  public String getCategory() {
    return category;
  }

  public void setCategory(String category) {
    this.category = category;
  }

  public int getStock() {
    return stock;
  }

  public void setStock(int stock) {
    this.stock = stock;
  }

  public String getStatus() {
    return status;
  }

  public void setStatus(String status) {
    this.status = status;
  }
}