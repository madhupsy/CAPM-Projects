namespace madhu.db;

type guid : String(32);

using {
    cuid,
    managed,
    temporal,
    Currency
} from '@sap/cds/common';
using {madhu.common} from './common';


context master {

    entity businesspartner {
        key NODE_KEY      : guid;
            BP_ROLE       : String(2);
            EMAIL_ADDRESS : String(64);
            PHONE_NUMBER  : String(20);
            FAX_NUMBER    : String(20);
            WEB_ADDRESS   : String(64);
            ADDRESS_GUID  : Association to address;
            BP_ID         : String(64);
            COMPANY_NAME  : String(80);
    }

    annotate businesspartner with {
        NODE_KEY      @title: '{i18n>bp_key}';
        BP_ROLE       @title: '{i18n>bp_role}';
        EMAIL_ADDRESS @title: '{i18n>email}';
        COMPANY_NAME  @title: '{i18n>com_name}';
        BP_ID         @title: '{i18n>bp_id}'

    };


    entity address {
        key NODE_KEY        : guid;
            CITY            : String(64);
            POSTAL_CODE     : String(14);
            STREET          : String(64);
            BUILDING        : String(64);
            COUNTRY         : String(2);
            ADDRESS_TYPE    : String(2);
            VAL_START_DATE  : Date;
            VAL_END_DATE    : Date;
            LATITUDE        : Decimal;
            LONGITUDE       : Decimal;
            businesspartner : Association to one businesspartner
                                  on businesspartner.ADDRESS_GUID = $self;
    }

    entity product {
        key NODE_KEY               : guid;
            PRODUCT_ID             : guid;
            TYPE_CODE              : String(2);
            CATEGORY               : String(32);
            SUPPLIER_GUID_NODE_KEY : Association to master.businesspartner;
            TAX_TARIF_CODE         : Integer;
            MEASURE_UNIT           : String(2);
            WEIGHT_MEASURE         : Decimal(15,2);
            WEIGHT_UNIT            : String(2);
            CURRENCY_CODE          : String(10);
            PRICE                  : Decimal(15, 2);
            WIDTH                  : Decimal(15, 2);
            DEPTH                  : Decimal(15, 2);
            HEIGHT                 : Decimal(15, 2);
            DIM_UNIT               : String(5);
            DESCRIPTION            : localized String(255);
    }

    // entity product_texts {
    //     key NODE_KEY    : guid;
    //     key locale      : String(200);
    //         DESCRIPTION : String(200);
    // }

    entity employees : cuid, managed {

        nameFirst     : String(40);
        nameMiddle    : String(40);
        nameLast      : String(40);
        nameInitials  : String(40);

        sex           : common.gnder;
        language      : String(5);

        phoneNumber   : common.phoneNumber;
        email         : common.Email;

        loginName     : String(12);

        currency      : Currency;
        salaryAmount  : common.amountT;

        accountNumber : String(16);
        bankId        : String(20);
        bankName      : String(50);
    }
}


context transaction {
    entity poitems : common.Amount,cuid {
            PARENT_KEY   : Association to purchaseorder;
            PO_ITEM_POS  : Integer;
            PRODUCT_GUID : Association to master.product;
    }

    entity purchaseorder : common.Amount,cuid {
            PO_ID                 : String(64);
            PARTNER_GUID_NODE_KEY : Association to master.businesspartner;
            LIFECYCLE_STATUS      : String(64);
            OVERALL_STATUS        : String(64);
            Items                 : Composition of many poitems
                                        on Items.PARENT_KEY = $self;
            NOTE                  : String(255);
    } 
}
