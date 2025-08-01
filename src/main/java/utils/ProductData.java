package utils;

import models.Product;
import java.util.Arrays;
import java.util.List;

public class ProductData {
    public static List<Product> getAllProducts() {
        return Arrays.asList(
            // === WHISKY ===
            new Product("Blue Label", "Image/bluelabel.png", "Premium", 35000.00, 27000.00, Arrays.asList("750ml", "1L"), "Whisky"),
            new Product("Black Label", "Image/blacklabel.png", "Classic", 8800.00, 6900.00, Arrays.asList("750ml", "1L"), "Whisky"),
            new Product("Jack Daniel's", "Image/jackdaneil.png", "Top Seller", 8300.00, 7000.00, Arrays.asList("1L"), "Whisky"),
            new Product("Gurkha Guns", "Image/gurkhaguns.png", "Rare", 2700.00, 2400.00, Arrays.asList("1L", "1.5L"), "Whisky"),
            new Product("Jameson", "Image/jameson.png", "Smooth", 7500.00, 7100.00, Arrays.asList("750ml"), "Whisky"),
            new Product("Johnnie Walker Red", "Image/johnniewalkerred.png", "Standard", 5500.00, 5000.00, Arrays.asList("750ml"), "Whisky"),
            new Product("Chivas Regal", "Image/chivasregal.png", "Premium", 10500.00, 9900.00, Arrays.asList("750ml", "1L"), "Whisky"),
            new Product("Ballantine's", "Image/ballantine.png", "Smooth", 6800.00, 6500.00, Arrays.asList("750ml"), "Whisky"),

            // === RUM ===
            new Product("Old Monk", "Image/oldmonk.png", "Classic", 1500.00, 1200.00, Arrays.asList("750ml", "1L"), "Rum"),
            new Product("Captain Morgan", "Imags/captainmorgan.png", "Spiced", 2300.00, 2000.00, Arrays.asList("750ml"), "Rum"),
            new Product("Bacardi White", "Image/bacardiwhite.png", "Smooth", 2500.00, 2300.00, Arrays.asList("750ml"), "Rum"),
            new Product("Khukri Rum", "Image/khukurirum.png", "Nepali", 1900.00, 1600.00, Arrays.asList("750ml"), "Rum"),
            new Product("Havana Club", "Image/havanaclub.png", "Cuban", 2700.00, 2500.00, Arrays.asList("750ml"), "Rum"),
            new Product("McDowell's No.1", "Image/mcdowel.png", "Popular", 1600.00, 1400.00, Arrays.asList("750ml"), "Rum"),
            new Product("Malibu", "Image/malibu.png", "Coconut", 3500.00, 3200.00, Arrays.asList("750ml"), "Rum"),
            new Product("Ron Zacapa", "Image/zacapa.png", "Aged", 6500.00, 6300.00, Arrays.asList("750ml"), "Rum"),

            // === WINE ===
            new Product("Sula Red", "Image/sulared.png", "Smooth", 1900.00, 1700.00, Arrays.asList("750ml"), "Wine"),
            new Product("Jacob's Creek", "Image/jacobcreek.png", "Classic", 2500.00, 2300.00, Arrays.asList("750ml"), "Wine"),
            new Product("Hardy's", "Image/hardy.png", "Australian", 2300.00, 2000.00, Arrays.asList("750ml"), "Wine"),
            new Product("Four Seasons", "Image/fourseason.png", "Sweet", 1500.00, 1300.00, Arrays.asList("750ml"), "Wine"),
            new Product("Baron Herzog", "Image/baronherzog.png", "Kosher", 2800.00, 2600.00, Arrays.asList("750ml"), "Wine"),
            new Product("Yellow Tail", "Image/yellowtail.png", "Popular", 2100.00, 1900.00, Arrays.asList("750ml"), "Wine"),
            new Product("La Vieille Ferme", "Image/lavielle.png", "French", 3200.00, 2900.00, Arrays.asList("750ml"), "Wine"),
            new Product("Fratelli Sangiovese", "Image/fratelli.png", "Italian", 2200.00, 2000.00, Arrays.asList("750ml"), "Wine"),

            // === BEER ===
            new Product("Heineken", "Image/Heineken.png", "International", 350.00, 330.00, Arrays.asList("330ml", "650ml"), "Beer"),
            new Product("Tuborg", "Image/tuborg.png", "Nepali", 250.00, 230.00, Arrays.asList("650ml"), "Beer"),
            new Product("Carlsberg", "Image/carlsberg.png", "Strong", 270.00, 250.00, Arrays.asList("650ml"), "Beer"),
            new Product("Budweiser", "Image/budwiser.png", "Classic", 320.00, 300.00, Arrays.asList("330ml", "650ml"), "Beer"),
            new Product("Corona", "Image/corona.png", "Light", 400.00, 370.00, Arrays.asList("330ml"), "Beer"),
            new Product("Gorkha Beer", "Image/gorkha.png", "Nepali", 270.00, 250.00, Arrays.asList("650ml"), "Beer"),
            new Product("Bira 91", "Image/bira.png", "Craft", 350.00, 330.00, Arrays.asList("330ml"), "Beer"),
            new Product("Stella Artois", "Image/stella.png", "Belgian", 420.00, 390.00, Arrays.asList("330ml"), "Beer")
        );
    }
} 