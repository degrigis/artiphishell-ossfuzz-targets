// Copyright 2023 Google LLC
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.
//
///////////////////////////////////////////////////////////////////////////
import com.code_intelligence.jazzer.api.FuzzedDataProvider;
import org.quartz.SchedulerException;
import org.quartz.xml.XMLSchedulingDataProcessor;
import org.quartz.spi.ClassLoadHelper;
import org.quartz.simpl.CascadingClassLoadHelper;
import org.quartz.impl.StdSchedulerFactory;
import org.quartz.Scheduler;

import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import javax.xml.parsers.ParserConfigurationException;

public class XMLSchedulingDataProcessorFuzzer {
    public static void fuzzerTestOneInput(FuzzedDataProvider data) {
        try {
            // Consume remaining bytes as a string and create an InputStream
            String xmlInput = data.consumeRemainingAsString();
            InputStream xmlStream = new ByteArrayInputStream(xmlInput.getBytes(StandardCharsets.UTF_8));
            
            ClassLoadHelper clhelper = new CascadingClassLoadHelper();
            clhelper.initialize();

            XMLSchedulingDataProcessor processor = new XMLSchedulingDataProcessor(clhelper);
            
            StdSchedulerFactory factory = new StdSchedulerFactory();
            Scheduler scheduler = factory.getScheduler();

            String systemId = new String("test");
            processor.processStreamAndScheduleJobs(xmlStream,systemId,scheduler);
            scheduler.start();
        } catch (ParserConfigurationException e) {
            // Handle XML parser configuration exceptions
        } catch (SchedulerException e) {
            // Known Exception
        } catch (Exception e) {
            // Catching any other unexpected exceptions for robustness
        }
    }
}
