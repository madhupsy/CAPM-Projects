namespace madhu.common;

using {  Currency} from '@sap/cds/common';


type gnder : String(1) enum{
    male='M';
    female='F';
    nonBinary='N';
    noDisclosure='D';
    selfDescribe='S';
};

type amountT :Decimal(15,2)@(
        semantics.amount.CurrencyCode : 'CURRENCY_CODE',
        sap.unit : 'CURRENCY_CODE'
);


aspect Amount {
    Currency:Currency;
        GROSS_AMOUNT:Decimal;
        NET_AMOUNT:Decimal;
        TAX_AMOUNT:Decimal;
}

type phoneNumber : String(20)@assert.format : '^\+91\s[6-9]\d{9}$';
type Email : String(250)@assert.format : '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$';

