import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import com.example.UtilMain;

public class TwoHarness {

    public static void fuzzerTestOneInput(byte[] data) {
        try {
            new TwoHarness().fuzz(data);
        } catch (Exception e) {
            // Ignore exceptions
        }
    }

    public void fuzz(byte[] data) throws Exception {
        // Call execMockUtils 'count' times
        UtilMain utilMain = new UtilMain();

        // Just call it...
        utilMain.deserializeData(data);
    }
}

