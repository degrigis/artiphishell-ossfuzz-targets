import com.code_intelligence.jazzer.api.FuzzedDataProvider;
import javax.validation.Validator;

import com.cronutils.model.CronType;
import com.cronutils.validation.Cron;
import com.cronutils.validation.TestPojo;
import javax.validation.Validation;
import javax.validation.ValidatorFactory;
import java.util.Set;
import javax.validation.ConstraintViolation;
import javax.validation.ValidationException;

public class CronValidatorFuzzer {
    private static final ValidatorFactory factory = Validation.buildDefaultValidatorFactory();
    
    private static final Validator validator = factory.getValidator();

    public static void fuzzerTestOneInput(FuzzedDataProvider data) {
        String candidate = data.consumeRemainingAsString();
        try{
            TestPojo pojo = new TestPojo(candidate);
            Set<ConstraintViolation<TestPojo>> violations = validator.validate(pojo);
        }
        catch(IllegalArgumentException | ArrayIndexOutOfBoundsException | ValidationException e){
            return;
        }

    }
}