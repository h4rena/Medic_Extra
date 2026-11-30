package main.java.medic.service;

import java.awt.image.BufferedImage;
import java.nio.file.Files;
import java.nio.file.Path;
import javax.imageio.ImageIO;

import org.springframework.stereotype.Service;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.client.j2se.MatrixToImageWriter;
import com.google.zxing.qrcode.QRCodeWriter;

import main.java.utils.AppConfig;

@Service
public class PatientQrService {

    public void generate(String id) {
        if (id == null || id.isBlank()) {
            return;
        }

        String content = AppConfig
                .get("qr.url.template", "https://localhost:7777/patients/{id}")
                .replace("{id}", id);

        String path = AppConfig
                .get("qr.dir.template", "/usr/local/cdn/patient/{id}/qrcode/{id}_qrcode.jpeg")
                .replace("{id}", id);

        Path target = Path.of(path);
        if (Files.exists(target)) {
            return;
        }

        try {
            Path parent = target.getParent();
            if (parent != null) {
                Files.createDirectories(parent);
            }

            BufferedImage image = MatrixToImageWriter.toBufferedImage(
                    new QRCodeWriter().encode(content, BarcodeFormat.QR_CODE, 320, 320));

            ImageIO.write(image, "jpeg", target.toFile());
        } catch (Exception e) {
            throw new IllegalStateException("Generation QR impossible pour " + id, e);
        }
    }
}