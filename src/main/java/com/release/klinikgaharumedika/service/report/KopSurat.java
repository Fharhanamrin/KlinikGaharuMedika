package com.release.klinikgaharumedika.service.report;

import com.release.klinikgaharumedika.model.User;
import com.release.klinikgaharumedika.state.SessionManager;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Locale;
import java.util.Map;

/**
 * Identitas klinik untuk kop surat dan blok tanda tangan semua laporan PDF.
 * Data di bawah masih dummy; ganti di sini kalau data asli klinik sudah ada.
 */
public final class KopSurat {

    public static final String NAMA_KLINIK = "Klinik Gaharu Medika";
    public static final String INISIAL = "G";
    public static final String ALAMAT = "Jl. Gaharu Medika No. 1, Jakarta";
    public static final String KONTAK = "Telp. (021) 555-1200 | Email: admin@gaharumedika.id";
    public static final String KOTA = "Jakarta";
    public static final String KEPALA_KLINIK = "dr. Andi Saputra";

    private static final Locale LOCALE = new Locale("id", "ID");
    private static final DateTimeFormatter TANGGAL_TTD =
            DateTimeFormatter.ofPattern("EEEE, dd MMMM yyyy", LOCALE);

    private KopSurat() {
    }

    public static void isiParameter(Map<String, Object> parameters) {
        parameters.put("KLINIK_NAMA", NAMA_KLINIK);
        parameters.put("KLINIK_INITIAL", INISIAL);
        parameters.put("KLINIK_ALAMAT", ALAMAT);
        parameters.put("KLINIK_KONTAK", KONTAK);
        parameters.put("TEMPAT_TANGGAL_LABEL", KOTA + ", " + capitalizeWords(TANGGAL_TTD.format(LocalDate.now())));
        parameters.put("KEPALA_KLINIK_NAMA", KEPALA_KLINIK);
        parameters.put("ADMIN_NAMA", namaAdmin());
    }

    private static String namaAdmin() {
        User user = SessionManager.getInstance().getCurrentUser();
        return user != null ? user.getDisplayName() : "Admin";
    }

    private static String capitalizeWords(String value) {
        StringBuilder result = new StringBuilder();
        for (String word : value.split(" ")) {
            if (!result.isEmpty()) {
                result.append(' ');
            }
            result.append(word.substring(0, 1).toUpperCase(LOCALE)).append(word.substring(1));
        }
        return result.toString();
    }
}
