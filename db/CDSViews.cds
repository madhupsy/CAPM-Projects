namespace madhu.db;


using {
    madhu.db.master,
    madhu.db.transaction
} from './datamodels';

context CDSViews {
    define view ![POWorklist] as
        select from transaction.purchaseorder {
            key PO_ID                          as ![purchaseorderid],
                Items.Currency.code            as ![Currencycode],
                Items.GROSS_AMOUNT             as ![GrossAmount],
                Items.NET_AMOUNT               as ![NetAmount],
                Items.TAX_AMOUNT               as ![TaxAmount],
                Items.PRODUCT_GUID.DESCRIPTION as ![Description],
            key Items.PO_ITEM_POS              as ![ItemPosition],
                Items.Currency.code
                                  as ![CurrencyCode1],
                LIFECYCLE_STATUS               as ![POstatus]
        }

    define view ProductValuehelp as
        select from master.product {

            @EndUserText.Label: [
                {
                    language: 'EN',
                    text    : 'ProductID'
                },
                {
                    language: 'EN',
                    text    : 'ProductID'
                }
            ]
            PRODUCT_ID  as ![productId],
            @EndUserText.Label: [
                {
                    language: 'EN',
                    text    : 'Product Description'
                },
                {
                    language: 'EN',
                    text    : 'Prodekt description'
                }
            ]
            DESCRIPTION as ![Description],
        };

    define view ![ItemView] as
        select from transaction.poitems {
            PARENT_KEY.PARTNER_GUID_NODE_KEY.NODE_KEY as ![partner],
            PRODUCT_GUID.NODE_KEY                     as ![ProductID],
            Currency.code                             as ![CurrencyCode],
            GROSS_AMOUNT                              as ![GrossAmt],
            TAX_AMOUNT                                as ![TaxAmt],
            NET_AMOUNT                                as ![NetAmt],
            PARENT_KEY.OVERALL_STATUS                 as ![POStatus]
        }

    define view ![productViewSub] as
        select from master.product as prod {
          key  PRODUCT_ID        as ![ProductID],
            texts.DESCRIPTION as ![ProductDesc],
            (
                select from transaction.poitems as a {
                    SUM(a.GROSS_AMOUNT) as SUM
                }
                where
                    a.PRODUCT_GUID.NODE_KEY = prod.NODE_KEY
            )                 as pO_Sum : Decimal(15, 2)
        };


    define view ![ProductView] as
        select from master.product
        mixin {
            PO_Orders : Association[ * ] to ItemView
                            on PO_Orders.ProductID = $projection.ProductID

        }
        into {
            NODE_KEY                                 as ![ProductID],
            DESCRIPTION,
            CATEGORY                                 as ![Category],
            PRICE                                    as ![Price],
            TYPE_CODE                                as ![TypeCode],
            SUPPLIER_GUID_NODE_KEY.BP_ID             as ![BP_Id],
            SUPPLIER_GUID_NODE_KEY.COMPANY_NAME      as ![CompanyName],
            SUPPLIER_GUID_NODE_KEY.ADDRESS_GUID.CITY as ![City],
            SUPPLIER_GUID_NODE_KEY.ADDRESS_GUID.COUNTRY as ![Country],
            PO_Orders
        }


        define view CProductValuesView as select from ProductView{
            ProductID,
            Country,
            PO_Orders.CurrencyCode as ![Currncycode],
            SUM(PO_Orders.GrossAmt) as ![POGrossAmt] :Decimal(15,2)
            
        }group by ProductID,Country,PO_Orders.CurrencyCode
}
