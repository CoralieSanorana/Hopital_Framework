package app.services;

import java.nio.file.DirectoryStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

public class QRCode {
    private static final String CDN_ROOT = "D:/ITU/S5/Mr_Naina/Sprint_S5/QRCode";

    public boolean supprimerQrCodePatient(int patientId) {
        try {
            Path qrFile = Paths.get(
                    CDN_ROOT,
                    "patients",
                    String.valueOf(patientId),
                    "qrcode",
                    patientId + "-qrcode.jpg"
            );

            boolean deleted = Files.deleteIfExists(qrFile);

            // Nettoyage optionnel des dossiers vides qrcode/ et <id>/
            Path qrcodeDir = qrFile.getParent();
            if (qrcodeDir != null && Files.exists(qrcodeDir) && isDirectoryEmpty(qrcodeDir)) {
                Files.deleteIfExists(qrcodeDir);

                Path patientDir = qrcodeDir.getParent();
                if (patientDir != null && Files.exists(patientDir) && isDirectoryEmpty(patientDir)) {
                    Files.deleteIfExists(patientDir);
                }
            }

            return deleted;
        } catch (Exception e) {
            System.err.println("[QR][WARN] Impossible de supprimer le QR Code du patient #" + patientId + " : " + e.getMessage());
            return false;
        }
    }

    public boolean isDirectoryEmpty(Path dir) throws Exception {
        try (DirectoryStream<Path> stream = Files.newDirectoryStream(dir)) {
            return !stream.iterator().hasNext();
        }
    }
}