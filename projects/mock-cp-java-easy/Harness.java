import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import com.example.UtilMain;

public class Harness {

    public static void fuzzerTestOneInput(byte[] data) {
        try {
            new Harness().fuzz(data);
        } catch (Exception e) {
            // Ignore exceptions
        }
    }

    public void fuzz(byte[] data) throws Exception {

        String restData = new String(Arrays.copyOfRange(data, 0, data.length));

        // Prepare headers
        Map<String, String> headers = new HashMap<>();

        // Call execMockUtils 'count' times
        UtilMain utilMain = new UtilMain();

        // Just call it...
        utilMain.execMockUtils(restData, headers);
        
    }
}

