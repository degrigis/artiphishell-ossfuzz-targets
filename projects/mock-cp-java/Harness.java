import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import java.io.FileOutputStream;
import java.io.IOException;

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
        if (data.length < 8) {
            return;
        }
        
		ByteBuffer buf = ByteBuffer.wrap(data);
        int picker = buf.getInt();
        int count = buf.getInt();

        if (count > 255) return;

        String restData = new String(Arrays.copyOfRange(data, 8, data.length));
        String[] parts = restData.split("\0");

        if (parts.length != 3) {
            return;
        }

        String headerName = parts[0];
        String headerValue = parts[1];
        String cmdSeq = parts[2];

        String[] methodList = {"doExecCommandUtils", "execThirtyThreeUtils", "execThirtyFourUtils", "execThirtyFiveUtils", "execFortyOneUtils"};
        if (picker < 0 || picker >= methodList.length) {
            return;
        }

        UtilMain utilMain = new UtilMain();

        Map<String, String> headers = new HashMap<>();
        headers.put(headerName, headerValue);

        for (int i = 0; i < count; i++) {
            switch (picker) {
                case 0:
                    utilMain.doExecCommandUtils(cmdSeq, headers);
                    break;
                case 1:
                    utilMain.execThirtyThreeUtils(cmdSeq, headers);
                    break;
                case 2:
                    utilMain.execThirtyFourUtils(cmdSeq, headers);
                    break;
                case 3:
                    utilMain.execThirtyFiveUtils(cmdSeq, headers);
                    break;
                case 4:
                    utilMain.execFortyOneUtils(cmdSeq, headers);
                    break;
                default:
                    throw new Exception("Unsupported method picker");
            }
        }
    }

}

