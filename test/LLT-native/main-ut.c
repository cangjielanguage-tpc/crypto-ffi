void setup_rsa_tests(void);
void setup_hmac_tests(void);
void setup_ec_tests(void);
void dh_setup_tests(void);
void dsa_setup_tests(void);

int main()
{
    setup_rsa_tests();
    setup_hmac_tests();
    setup_ec_tests();
    dh_setup_tests();
    dsa_setup_tests();
    return 0;
}