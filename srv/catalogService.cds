using {
    madhu.db.master,
    madhu.db.transaction
} from '../db/datamodels';


service catalogService @(path: '/catalogService') {

    //    @Capabilities : { Insertable,Updatable,Deletable }
    entity employeeSet                        as projection on master.employees;
    entity addressSet                         as projection on master.address;
    // @Capabilities : { Insertable,Updatable : false,Deletable }
    entity productSet                         as projection on master.product;
    //  @readonly
    entity businesspartner                    as projection on master.businesspartner;

    entity POs @(
        title              : '{i18n>poHeader}',
        odata.draft.enabled: true,
        restrict           : [
            {
                grant: ['READ'],
                to   : ['Viewer']
            },
            {
                grant: ['*'],
                to   : ['Admin']
            }
        ]
    )                                         as
        projection on transaction.purchaseorder {
            *,
            round(
                GROSS_AMOUNT, 2
            )   as GROSS_AMOUNT     : Decimal(15, 2),
            case
                LIFECYCLE_STATUS
                when 'N'
                     then 'New'
                when 'B'
                     then 'Blocked'
                when 'D'
                     then 'Delivered'
            end as LIFECYCLE_STATUS : String(20),
            case
                LIFECYCLE_STATUS
                when 'N'
                     then 2
                when 'D'
                     then 3
                when 'B'
                     then 1
            end as criticality      : Integer,
            Items                   : redirected to POItems
        }
        actions {
            function largestOrder() returns array of POs;
            action   boost()        returns POs;
        }

    entity POItems @(title: '{i18n>poItems}') as
        projection on transaction.poitems {
            *,
            PARENT_KEY   : redirected to POs,
            PRODUCT_GUID : redirected to productSet
        }

}

annotate catalogService.POs actions {
    boost @(
        Core.OperationAvailable: true,
        Common.SideEffects     : {
            $Type         : 'Common.SideEffectsType',
            TargetEntities: [in]
        }
    );
}
