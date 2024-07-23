# Endpoint Description

The Currency Conversion API provides endpoints for converting currency values. Below is a detailed description of the available endpoints, including methods, parameters, and usage examples.

## Convert Currency Endpoint

### Endpoint
`GET /api/v1/conversions/convert`

### Description
Converts the source currency to the target currency.

### Parameters

- **source** (required): The source currency code (e.g., "USD").
- **target** (required): The target currency code (e.g., "BRL").
- **amount** (required): The amount to be converted.

### List of Currency Codes

- AED (UAE Dirham - United Arab Emirates)
- AFN (Afghan Afghani - Afghanistan)
- ALL (Albanian Lek - Albania)
- AMD (Armenian Dram - Armenia)
- ANG (Netherlands Antillian Guilder - Netherlands Antilles)
- AOA (Angolan Kwanza - Angola)
- ARS (Argentine Peso - Argentina)
- AUD (Australian Dollar - Australia)
- AWG (Aruban Florin - Aruba)
- AZN (Azerbaijani Manat - Azerbaijan)
- BAM (Bosnia and Herzegovina Mark - Bosnia and Herzegovina)
- BBD (Barbados Dollar - Barbados)
- BDT (Bangladeshi Taka - Bangladesh)
- BGN (Bulgarian Lev - Bulgaria)
- BHD (Bahraini Dinar - Bahrain)
- BIF (Burundian Franc - Burundi)
- BMD (Bermudian Dollar - Bermuda)
- BND (Brunei Dollar - Brunei)
- BOB (Bolivian Boliviano - Bolivia)
- BRL (Brazilian Real - Brazil)
- BSD (Bahamian Dollar - Bahamas)
- BTN (Bhutanese Ngultrum - Bhutan)
- BWP (Botswana Pula - Botswana)
- BYN (Belarusian Ruble - Belarus)
- BZD (Belize Dollar - Belize)
- CAD (Canadian Dollar - Canada)
- CDF (Congolese Franc - Democratic Republic of the Congo)
- CHF (Swiss Franc - Switzerland)
- CLP (Chilean Peso - Chile)
- CNY (Chinese Renminbi - China)
- COP (Colombian Peso - Colombia)
- CRC (Costa Rican Colon - Costa Rica)
- CUP (Cuban Peso - Cuba)
- CVE (Cape Verdean Escudo - Cape Verde)
- CZK (Czech Koruna - Czech Republic)
- DJF (Djiboutian Franc - Djibouti)
- DKK (Danish Krone - Denmark)
- DOP (Dominican Peso - Dominican Republic)
- DZD (Algerian Dinar - Algeria)
- EGP (Egyptian Pound - Egypt)
- ERN (Eritrean Nakfa - Eritrea)
- ETB (Ethiopian Birr - Ethiopia)
- EUR (Euro - European Union)
- FJD (Fiji Dollar - Fiji)
- FKP (Falkland Islands Pound - Falkland Islands)
- FOK (Faroese Króna - Faroe Islands)
- GBP (Pound Sterling - United Kingdom)
- GEL (Georgian Lari - Georgia)
- GGP (Guernsey Pound - Guernsey)
- GHS (Ghanaian Cedi - Ghana)
- GIP (Gibraltar Pound - Gibraltar)
- GMD (Gambian Dalasi - The Gambia)
- GNF (Guinean Franc - Guinea)
- GTQ (Guatemalan Quetzal - Guatemala)
- GYD (Guyanese Dollar - Guyana)
- HKD (Hong Kong Dollar - Hong Kong)
- HNL (Honduran Lempira - Honduras)
- HRK (Croatian Kuna - Croatia)
- HTG (Haitian Gourde - Haiti)
- HUF (Hungarian Forint - Hungary)
- IDR (Indonesian Rupiah - Indonesia)
- ILS (Israeli New Shekel - Israel)
- IMP (Manx Pound - Isle of Man)
- INR (Indian Rupee - India)
- IQD (Iraqi Dinar - Iraq)
- IRR (Iranian Rial - Iran)
- ISK (Icelandic Króna - Iceland)
- JEP (Jersey Pound - Jersey)
- JMD (Jamaican Dollar - Jamaica)
- JOD (Jordanian Dinar - Jordan)
- JPY (Japanese Yen - Japan)
- KES (Kenyan Shilling - Kenya)
- KGS (Kyrgyzstani Som - Kyrgyzstan)
- KHR (Cambodian Riel - Cambodia)
- KID (Kiribati Dollar - Kiribati)
- KMF (Comorian Franc - Comoros)
- KRW (South Korean Won - South Korea)
- KWD (Kuwaiti Dinar - Kuwait)
- KYD (Cayman Islands Dollar - Cayman Islands)
- KZT (Kazakhstani Tenge - Kazakhstan)
- LAK (Lao Kip - Laos)
- LBP (Lebanese Pound - Lebanon)
- LKR (Sri Lanka Rupee - Sri Lanka)
- LRD (Liberian Dollar - Liberia)
- LSL (Lesotho Loti - Lesotho)
- LYD (Libyan Dinar - Libya)
- MAD (Moroccan Dirham - Morocco)
- MDL (Moldovan Leu - Moldova)
- MGA (Malagasy Ariary - Madagascar)
- MKD (Macedonian Denar - North Macedonia)
- MMK (Burmese Kyat - Myanmar)
- MNT (Mongolian Tögrög - Mongolia)
- MOP (Macanese Pataca - Macau)
- MRU (Mauritanian Ouguiya - Mauritania)
- MUR (Mauritian Rupee - Mauritius)
- MVR (Maldivian Rufiyaa - Maldives)
- MWK (Malawian Kwacha - Malawi)
- MXN (Mexican Peso - Mexico)
- MYR (Malaysian Ringgit - Malaysia)
- MZN (Mozambican Metical - Mozambique)
- NAD (Namibian Dollar - Namibia)
- NGN (Nigerian Naira - Nigeria)
- NIO (Nicaraguan Córdoba - Nicaragua)
- NOK (Norwegian Krone - Norway)
- NPR (Nepalese Rupee - Nepal)
- NZD (New Zealand Dollar - New Zealand)
- OMR (Omani Rial - Oman)
- PAB (Panamanian Balboa - Panama)
- PEN (Peruvian Sol - Peru)
- PGK (Papua New Guinean Kina - Papua New Guinea)
- PHP (Philippine Peso - Philippines)
- PKR (Pakistani Rupee - Pakistan)
- PLN (Polish Złoty - Poland)
- PYG (Paraguayan Guaraní - Paraguay)
- QAR (Qatari Riyal - Qatar)
- RON (Romanian Leu - Romania)
- RSD (Serbian Dinar - Serbia)
- RUB (Russian Ruble - Russia)
- RWF (Rwandan Franc - Rwanda)
- SAR (Saudi Riyal - Saudi Arabia)
- SBD (Solomon Islands Dollar - Solomon Islands)
- SCR (Seychellois Rupee - Seychelles)
- SDG (Sudanese Pound - Sudan)
- SEK (Swedish Krona - Sweden)
- SGD (Singapore Dollar - Singapore)
- SHP (Saint Helena Pound - Saint Helena)
- SLE (Sierra Leonean Leone - Sierra Leone)
- SOS (Somali Shilling - Somalia)
- SRD (Surinamese Dollar - Suriname)
- SSP (South Sudanese Pound - South Sudan)
- STN (São Tomé and Príncipe Dobra - São Tomé and Príncipe)
- SYP (Syrian Pound - Syria)
- SZL (Eswatini Lilangeni - Eswatini)
- THB (Thai Baht - Thailand)
- TJS (Tajikistani Somoni - Tajikistan)
- TMT (Turkmenistan Manat - Turkmenistan)
- TND (Tunisian Dinar - Tunisia)
- TOP (Tongan Paʻanga - Tonga)
- TRY (Turkish Lira - Turkey)
- TTD (Trinidad and Tobago Dollar - Trinidad and Tobago)
- TVD (Tuvaluan Dollar - Tuvalu)
- TWD (New Taiwan Dollar - Taiwan)
- TZS (Tanzanian Shilling - Tanzania)
- UAH (Ukrainian Hryvnia - Ukraine)
- UGX (Ugandan Shilling - Uganda)
- USD (United States Dollar - United States)
- UYU (Uruguayan Peso - Uruguay)
- UZS (Uzbekistani So'm - Uzbekistan)
- VES (Venezuelan Bolívar Soberano - Venezuela)
- VND (Vietnamese Đồng - Vietnam)
- VUV (Vanuatu Vatu - Vanuatu)
- WST (Samoan Tālā - Samoa)
- XAF (Central African CFA Franc - CEMAC)
- XCD (East Caribbean Dollar - Organisation of Eastern Caribbean States)
- XDR (Special Drawing Rights - International Monetary Fund)
- XOF (West African CFA franc - CFA)
- XPF (CFP Franc - Collectivités d'Outre-Mer)
- YER (Yemeni Rial - Yemen)
- ZAR (South African Rand - South Africa)
- ZMW (Zambian Kwacha - Zambia)
- ZWL (Zimbabwean Dollar - Zimbabwe)

### Example Request

```bash
curl -X GET "http://localhost:8080/api/v1/conversions/convert?source=USD&target=BRL&amount=100" -H "Accept: application/json"
```

### Example Response

```json
{
  "sourceCurrency": "USD",
  "targetCurrency": "BRL",
  "conversionRate": 5.25,
  "queryDate": "2024-07-12T18:12:24",
  "amount": 100.0,
  "convertedAmount": 525.0
}
```

### Response Codes

- **200 OK**: Successful operation.
- **400 Bad Request**: Invalid input parameters.

## Swagger Documentation

The API is documented using Swagger. You can access the interactive API documentation at [http://localhost:8080/swagger-ui/](http://localhost:8080/swagger-ui/).

### Swagger Configuration in `pom.xml`

```xml
<dependency>
    <groupId>io.swagger</groupId>
    <artifactId>swagger-annotations</artifactId>
    <version>1.5.21</version>
</dependency>
<dependency>
    <groupId>io.swagger</groupId>
    <artifactId>swagger-models</artifactId>
    <version>1.5.21</version>
</dependency>

<plugin>
    <groupId>com.github.kongchen</groupId>
    <artifactId>swagger-maven-plugin</artifactId>
    <version>3.1.8</version>
    <configuration>
        <apiSources>
            <apiSource>
                <springmvc>true</springmvc>
                <locations>com.shelson.application</locations>
                <schemes>http,https</schemes>
                <host>localhost:8080</host>
                <basePath>/api-doc</basePath>
                <info>
                    <title>Currency Conversion API</title>
                    <version>v1</version>
                    <description>API for converting currency rates</description>
                    <contact>
                        <email>shelson@gmail.com</email>
                        <name>Shelson Ferrari</name>
                        <url>https://about.me/shelson</url>
                    </contact>
                    <license>
                        <url>https://github.com/33mestre/java_base/blob/master/LICENSES</url>
                        <name>Dual Licence - MIT License and Apache License 2.0</name>
                    </license>
                </info>
                <outputFormats>json,yaml</outputFormats>
                <outputPath>sys/swagger</outputPath>
                <swaggerDirectory>sys</swaggerDirectory>
                <securityDefinitions>
                    <securityDefinition>
                        <name>basicAuth</name>
                        <type>basic</type>
                    </securityDefinition>
                </securityDefinitions>
            </apiSource>
        </apiSources>
    </configuration>
</plugin>
```

The `openapi/swagger.json` and `openapi/swagger.yaml` files are generated dynamically by the CI/CD process.

### CI/CD Process to Generate Swagger Files

#### Generating Swagger Files

The following command is used to generate the Swagger files during the build process:

mvn clean install swagger:generate

#### Retrieving SHA of Files in CI/CD

The following CI/CD configuration snippet retrieves the SHA of specified files and sets them as environment variables:

```yml
# Gets the SHA of specified files if they exist and sets them as environment variables
# Files: CHANGELOG.md, .env, DIRECTORY.md, openapi/swagger.json, openapi/swagger.yaml

- name: Get SHA of files if they exist
  if: env.is_primary == 'true'
  id: get-sha
  run: |
    # Function to get the SHA of a file and set it as an environment variable
    get_sha() {
      local file_path=$1
      local var_name=$2
      local sha=$(curl -s -H "Authorization: Bearer $GITHUB_TOKEN" -H "Accept: application/vnd.github.v3+json" https://api.github.com/repos/${{ github.repository }}/contents/$file_path | jq -r .sha)
      if [ "$sha" != "null" ]; then
        echo "${var_name}=${sha}" >> $GITHUB_ENV
      else
        echo "${var_name}=" >> $GITHUB_ENV
      fi
    }

    get_sha "CHANGELOG.md" "changelog_sha"
    get_sha ".env" "env_sha"
    get_sha "DIRECTORY.md" "directory_sha"
    get_sha "openapi/swagger.json" "swagger_json_sha"
    get_sha "openapi/swagger.yaml" "swagger_yaml_sha"
  env:
    GITHUB_TOKEN: ${{ secrets.TOKEN }}
```

## Controller Documentation

### CurrencyConversionController

This controller handles currency conversion operations and provides an endpoint for converting values between different currencies.

```java
/**
 * Controller responsible for currency conversion operations.
 * Provides endpoints for converting values between different currencies.
 */
@RestController
@RequestMapping("/api/v1/conversions")
@Api(value = "Currency Conversion Controller", description = "Currency conversion operations")
public class CurrencyConversionController {

    @Autowired
    private CurrencyConversionService currencyConversionService;

    /**
     * Converts the source currency to the target currency.
     * 
     * @param source The source currency. Example: USD.
     * @param target The target currency. Example: BRL.
     * @param amount The amount to be converted. Example: 100.0.
     * @return A {@link CurrencyConversionDTO} containing the conversion details.
     * @throws BusinessException 
     */
    @GetMapping("/convert")
    @ApiOperation(value = "Converts the source currency to the target currency", notes = "Returns the currency conversion details")
    @ApiResponses(value = {
            @ApiResponse(code = 200, message = "Successful operation", response = CurrencyConversionDTO.class),
            @ApiResponse(code = 400, message = "Invalid input")
    })
    public CurrencyConversionDTO convertCurrency(
            @RequestParam @ApiParam(value = "Source currency", example = "USD") Currency source, 
            @RequestParam @ApiParam(value = "Target currency", example = "BRL") Currency target,
            @RequestParam @ApiParam(value = "Amount to be converted", example = "100.0") double amount) throws BusinessException {
        return currencyConversionService.convertCurrency(source, target, amount);
    }
}
```

The `CurrencyConversionController` class provides an endpoint for converting currency values. The Swagger annotations (`@Api`, `@ApiOperation`, `@ApiResponses`, and `@ApiParam`) are used to generate the Swagger documentation for this endpoint.

### CurrencyConversionDTO

This DTO represents the details about the currency conversion and includes various fields with Swagger annotations to describe the properties.

```java
/**
 * DTO that represents details about the currency conversion.
 */
@ApiModel(description = "Details about the currency conversion")
public class CurrencyConversionDTO {

    @ApiModelProperty(value = "Source currency", example = "USD", required = true)
    @NotNull(message = "Source currency cannot be null")
    private Currency sourceCurrency;

    @ApiModelProperty(value = "Target currency", example = "BRL", required = true)
    @NotNull(message = "Target currency cannot be null")
    private Currency targetCurrency;

    @ApiModelProperty(value = "Conversion rate", example = "5.25", required = true)
    @Positive(message = "Conversion rate must be positive")
    private double conversionRate;

    @ApiModelProperty(value = "Query date and time", example = "2024-07-12T18:12:24", required = true)
    @PastOrPresent(message = "Query date cannot be in the future")
    private LocalDateTime queryDate;
    
    @ApiModelProperty(value = "Amount to be converted", example = "100.0", required = true)
    @Positive(message = "Amount must be greater than zero")
    private double amount;

    @ApiModelProperty(value = "Converted amount", example = "850.0", required = true)
    @Positive(message = "Converted amount must be greater than zero")
    private double convertedAmount;

    // Default constructor
    public CurrencyConversionDTO() {
    }

    // Constructor with all parameters
    public CurrencyConversionDTO(Currency sourceCurrency, Currency targetCurrency, double conversionRate, LocalDateTime queryDate, double amount, double convertedAmount) {
        this.sourceCurrency = sourceCurrency;
        this.targetCurrency = targetCurrency;
        this.conversionRate = conversionRate;
        this.queryDate = queryDate;
        this.amount = amount;
        this.convertedAmount = convertedAmount;
    }

    // Getters and Setters
    public Currency getSourceCurrency() {
        return sourceCurrency;
    }

    public void setSourceCurrency(Currency sourceCurrency) {
        this.sourceCurrency = sourceCurrency;
    }

    public Currency getTargetCurrency() {
        return targetCurrency;
    }

    public void setTargetCurrency(Currency targetCurrency) {
        this.targetCurrency = targetCurrency;
    }

    public double getConversionRate() {
        return conversionRate;
    }

    public void setConversionRate(double conversionRate) {
        this.conversionRate = conversionRate;
    }

    public LocalDateTime getQueryDate() {
        return queryDate;
    }

    public void setQueryDate(LocalDateTime queryDate) {
        this.queryDate = queryDate;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public double getConvertedAmount() {
        return convertedAmount;
    }

    public void setConvertedAmount(double convertedAmount) {
        this.convertedAmount = convertedAmount;
    }

    @Override
    public String toString() {
        return "CurrencyConversionDTO{" +
                "sourceCurrency=" + sourceCurrency +
                ", targetCurrency=" + targetCurrency +
                ", conversionRate=" + conversionRate +
                ", queryDate=" + queryDate +
                ", amount=" + amount +
                ", convertedAmount=" + convertedAmount +
                '}';
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;

        CurrencyConversionDTO that = (CurrencyConversionDTO) o;

        if (Double.compare(that.conversionRate, conversionRate) != 0) return false;
        if (Double.compare(that.amount, amount) != 0) return false;
        if (Double.compare(that.convertedAmount, convertedAmount) != 0) return false;
        if (!sourceCurrency.equals(that.sourceCurrency)) return false;
        if (!targetCurrency.equals(that.targetCurrency)) return false;
        return queryDate.equals(that.queryDate);
    }

    @Override
    public int hashCode() {
        int result;
        long temp;
        result = sourceCurrency.hashCode();
        result = 31 * result + targetCurrency.hashCode();
        temp = Double.doubleToLongBits(conversionRate);
        result = 31 * result + (int) (temp ^ (temp >>> 32));
        result = 31 * result + queryDate.hashCode();
        temp = Double.doubleToLongBits(amount);
        result = 31 * result + (int) (temp ^ (temp >>> 32));
        temp = Double.doubleToLongBits(convertedAmount);
        result = 31 * result + (int) (temp ^ (temp >>> 32));
        return result;
    }
}
```

The `CurrencyConversionDTO` class represents the details of the currency conversion. It includes fields such as source currency, target currency, conversion rate, query date, amount, and converted amount. The Swagger annotations (`@ApiModel` and `@ApiModelProperty`) are used to generate the Swagger documentation for this DTO.


## Swagger Annotations Explained

### CurrencyConversionController

The `CurrencyConversionController` class uses several Swagger annotations to document the API endpoints.

- `@RestController`: Indicates that this class is a REST controller.
- `@RequestMapping("/api/v1/conversions")`: Specifies the base URL path for all endpoints in this controller.
- `@Api`: Adds metadata about the controller for Swagger documentation.
  - `value`: A brief description of the controller.
  - `description`: A detailed description of the controller.

#### convertCurrency Method

- `@GetMapping("/convert")`: Maps HTTP GET requests to this method, handling requests to `/api/v1/conversions/convert`.
- `@ApiOperation`: Adds metadata about the operation for Swagger documentation.
  - `value`: A brief description of the operation.
  - `notes`: Additional information about the operation.
- `@ApiResponses`: Defines the possible responses for the operation.
  - `@ApiResponse`: Describes a single response.
    - `code`: The HTTP status code of the response.
    - `message`: A brief description of the response.
    - `response`: The class of the response object.
- `@RequestParam`: Maps a request parameter to a method parameter.
  - `@ApiParam`: Adds metadata about the parameter for Swagger documentation.
    - `value`: A brief description of the parameter.
    - `example`: An example value for the parameter.

### CurrencyConversionDTO

The `CurrencyConversionDTO` class uses several Swagger annotations to document the model.

- `@ApiModel`: Adds metadata about the model for Swagger documentation.
  - `description`: A brief description of the model.

#### Fields

- `@ApiModelProperty`: Adds metadata about a field for Swagger documentation.
  - `value`: A brief description of the field.
  - `example`: An example value for the field.
  - `required`: Indicates whether the field is required.
- `@NotNull`: Ensures that the field is not null.
  - `message`: The error message if the validation fails.
- `@Positive`: Ensures that the field is a positive number.
  - `message`: The error message if the validation fails.
- `@PastOrPresent`: Ensures that the field is a date in the past or present.
  - `message`: The error message if the validation fails.
