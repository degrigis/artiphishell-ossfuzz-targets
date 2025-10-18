package harnesses;

import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

import com.code_intelligence.jazzer.api.FuzzedDataProvider;
import org.apache.tika.Tika;
import org.apache.tika.cli.TikaCLI;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.io.FileOutputStream;

public class FuzzerCPV1 {

        public static void fuzzerTestOneInput(FuzzedDataProvider data) {
                
                String tempDir = "/out/FuzzerCPV1_data/";
                String destinationFile = tempDir+ "FuzzingInput";
                byte[] fuzzedData = data.consumeRemainingAsBytes();
                if (fuzzedData.length == 0) {
                        return;
                }
                //System.out.println("fuzzData size: " + fuzzedData.length + " bytes");

                File outputFile = new File(destinationFile);
                try (OutputStream outputStream = new FileOutputStream(outputFile)) {
                        outputStream.write(fuzzedData);
                        //System.out.println("Data saved to file: " + outputFile.getAbsolutePath());
                } catch (Exception e) {
                        //System.err.println(e);
			return;
                }

                try {
                        String[] params = {"-h", destinationFile };
                        TikaCLI.main(params);
                } catch (Exception e) {
                        //System.err.println(e);
			return;
                }


        }
}
