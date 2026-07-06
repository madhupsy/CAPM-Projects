using {catalogService} from '../../srv/catalogService';

// @cds.odata.valuelist
annotate catalogService.POs with {
    PARTNER_GUID_NODE_KEY @(
        Common.Text            : PARTNER_GUID_NODE_KEY.COMPANY_NAME,
        Common.ValueList.entity: CatalogService.businesspartner
    )
}

@cds.odata.valuelist
annotate catalogService.businesspartner with @(UI.Identification: [{
    $Type: 'UI.DataField',
    Value: COMPANY_NAME,
}]);

annotate catalogService.POItems with {
    PRODUCT_GUID @(
        Common.Text            : PRODUCT_GUID.DESCRIPTION,
        Common.ValueList.entity: CatalogService.productSet
    )
}

@cds.odata.valuelist
annotate catalogService.productSet with @(UI.Identification: [{
    $Type: 'UI.DataField',
    Value: DESCRIPTION,
}]);


// annotate catalogService.POs with {
//     PARTNER_GUID_NODE_KEY @(
//         Common.Text            : PARTNER_GUID_NODE_KEY.COMPANY_NAME,
//         Common.TextArrangement : #TextOnly,
//         Common.ValueList       : {
//             $Type          : 'Common.ValueListType',
//             CollectionPath : 'businesspartner',           // ✅ matches service entity name
//             Parameters     : [
//                 {
//                     $Type             : 'Common.ValueListParameterOut',
//                     LocalDataProperty : PARTNER_GUID_NODE_KEY_NODE_KEY,  // ✅ FK field in POs (association foreign key)
//                     ValueListProperty : 'NODE_KEY'                        // ✅ PK in businesspartner
//                 },
//                 {
//                     $Type             : 'Common.ValueListParameterDisplayOnly',
//                     ValueListProperty : 'COMPANY_NAME'
//                 },
//                 {
//                     $Type             : 'Common.ValueListParameterDisplayOnly',
//                     ValueListProperty : 'BP_ID'
//                 },
//                 {
//                     $Type             : 'Common.ValueListParameterDisplayOnly',
//                     ValueListProperty : 'EMAIL_ADDRESS'
//                 }
//             ]
//         },
//         Common.ValueListWithFixedValues: false
//     );
// }

// @cds.odata.valuelist
// annotate catalogService.businesspartner with @(
//     UI.Identification : [
//         { $Type : 'UI.DataField', Value : NODE_KEY      },
//         { $Type : 'UI.DataField', Value : BP_ID         },
//         { $Type : 'UI.DataField', Value : COMPANY_NAME  },
//         { $Type : 'UI.DataField', Value : EMAIL_ADDRESS }
//     ]
// );


// annotate catalogService with @(
//     Common.SideEffects #boostSideEffect: {
//         $Type         : 'Common.SideEffectsType',
//         SourceActions : ['catalogService.boost'],   // ✅ unbound action name
//         TargetEntities: ['/catalogService/POs']     // ✅ tells LR to refresh POs table
//     }
// );


annotate catalogService.POs with @(
    UI.SelectionFields        : [
        PO_ID,
        GROSS_AMOUNT,
        LIFECYCLE_STATUS,
        OVERALL_STATUS,
        Currency_code
    ],
    // UI.DataPoint #Progress    : {
    //     Value        : GROSS_AMOUNT,
    //     TargetValue  : 10000000,
    //     Visualization: #Progress
    // },
    UI.LineItem               : [
        {
            Value: PO_ID,
            Label: 'PO ID',
            $Type: 'UI.DataField'
        },
        {
            Value: Currency_code,
            Label: 'Currency Code',
            $Type: 'UI.DataField'
        },
        {
            Value: GROSS_AMOUNT,
            Label: 'Gross Amount',
            $Type: 'UI.DataField'
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'CatalogService.boost',
            Label : '{i18n>boost}',
            Inline: true
        },
        // {
        //     $Type : 'UI.DataFieldForAnnotation',
        //     Label : 'Progress',
        //     Target: '@UI.DataPoint#Progress',
        // },
        {
            Value                    : LIFECYCLE_STATUS,
            Label                    : 'Lifecycle Status',
            $Type                    : 'UI.DataField',
            Criticality              : criticality,
            CriticalityRepresentation: #WithIcon
        },
        {
            Value: OVERALL_STATUS,
            Label: 'Overall Status',
            $Type: 'UI.DataField'
        }
    ],
    UI.HeaderInfo             : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : '{i18n>PO}',
        TypeNamePlural: '{i18n>POS}',
        Title         : {
            Value: PO_ID,
            Label: '{i18n>poID}'
        },
        Description   : {
            Value: PARTNER_GUID_NODE_KEY.COMPANY_NAME,
            Label: '{18n>desc}'
        },
        ImageUrl      : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ__9ZMIXDC9vQplzgmbS3GC5q1yoyqph8UKA&s'
    },
    UI.Facets                 : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General Information',
            Target: @UI.FieldGroup #generalInfo
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Item Table',
            Target: 'Items/@UI.LineItem'
        }
    ],
    UI.FieldGroup #generalInfo: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                Value: PO_ID,
                Label: 'PO ID',
                $Type: 'UI.DataField'
            },
            {
                Value: PARTNER_GUID_NODE_KEY_NODE_KEY,
                Label: 'Business Partner',
                $Type: 'UI.DataField'
            },
            {
                Value: PARTNER_GUID_NODE_KEY.COMPANY_NAME,
                Label: 'Company Name',
                $Type: 'UI.DataField'
            },
            {
                Value: GROSS_AMOUNT,
                Label: 'Gross Amount',
                $Type: 'UI.DataField'
            },
            {
                Value                    : LIFECYCLE_STATUS,
                Label                    : 'Lifecycle Status',
                $Type                    : 'UI.DataField',
                Criticality              : criticality,
                CriticalityRepresentation: #WithIcon
            },
            {
                Value: OVERALL_STATUS,
                Label: 'Overall Status',
                $Type: 'UI.DataField'
            }
        ]
    }
);

annotate catalogService.POItems with @(
    UI.LineItem              : [
        {
            Value: PO_ITEM_POS,
            Label: 'PO Item Position',
            $Type: 'UI.DataField'
        },
        {
            Value: PRODUCT_GUID.DESCRIPTION,
            Label: 'Product Description',
            $Type: 'UI.DataField'
        },
        {
            Value: GROSS_AMOUNT,
            Label: 'Gross Amount',
            $Type: 'UI.DataField'
        },
        {
            Value: TAX_AMOUNT,
            Label: 'Tax Amount',
            $Type: 'UI.DataField'
        },
        {
            Value: Currency.code,
            Label: 'Currency Code',
            $Type: 'UI.DataField'
        }
    ],
    UI.HeaderInfo            : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : '{i18n>poItem}',
        TypeNamePlural: '{i18n>poItems}',
        Title         : {
            Value: PRODUCT_GUID_NODE_KEY,
            Label: 'PO Item Position',
            $Type: 'UI.DataField'
        },
        Description   : {
            Value: PO_ITEM_POS,
            Label: 'Product Description',
            $Type: 'UI.DataField'
        },
        ImageUrl      : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ__9ZMIXDC9vQplzgmbS3GC5q1yoyqph8UKA&s'
    },
    UI.Facets                : [{
        $Type : 'UI.ReferenceFacet',
        Label : 'General Information',
        Target: @UI.FieldGroup #ItemHeader
    }],
    UI.FieldGroup #ItemHeader: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                Value: PO_ITEM_POS,
                Label: 'PO Item Position',
                $Type: 'UI.DataField'
            },
            {
                Value: PARTNER_GUID_NODE_KEY_NODE_KEY,
                Label: 'Business Partner',
                $Type: 'UI.DataField'
            },
            {
                Value: TAX_AMOUNT,
                Label: 'Tax Amount',
                $Type: 'UI.DataField'
            },
            {
                Value: NET_AMOUNT,
                Label: 'Net Amount',
                $Type: 'UI.DataField'
            },
            {
                Value: GROSS_AMOUNT,
                Label: 'Gross Amount',
                $Type: 'UI.DataField'
            },
            {
                Value: Currency_code,
                Label: 'Currency Code',
                $Type: 'UI.DataField'
            }
        ]
    }
);
