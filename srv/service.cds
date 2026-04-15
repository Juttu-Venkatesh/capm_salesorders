using my.salesapp as sal from '../db/schema';

service SalesService {

    @odata.draft.enabled // Add this if you want to use IsActiveEntity
    entity SalesHeader as projection on sal.SalesHeader{
        *, // All existing fields
        case 
            when overallStatus = 'Completed' then 3
            when overallStatus = 'In Process' then 2
            when overallStatus = 'New'        then 0
            when overallStatus = 'Cancelled'  then 1
            else 0 
        end as statusCriticality : Integer
    };
    
    @odata.draft.enabled
    entity SalesItems  as projection on sal.SalesItems;

}

annotate SalesService.SalesHeader with @(UI: {
    HeaderInfo           : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : 'SalesOrders',
        TypeNamePlural: 'SalesOrders',
    },
    LineItem             : [
        {
            $Type: 'UI.DataField',
            Value: ID
        },
        {
            $Type: 'UI.DataField',
            Value: customerName
        },
        {
            $Type: 'UI.DataField',
            Value: orderNumber
        },
        {
            $Type: 'UI.DataField',
            Value: overallStatus,
            Criticality: statusCriticality // This adds the color!
        },
        {
            $Type: 'UI.DataField',
            Value: salesOrganization
        },
        {
            $Type: 'UI.DataField',
            Value: totalAmount
        }
    ],

    FieldGroup #AdminData: {
        $Type: 'UI.FieldGroupType',
        Label: 'AdminInforamtion',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: createdAt
            },
            {
                $Type: 'UI.DataField',
                Value: createdBy
            },
            {
                $Type: 'UI.DataField',
                Value: IsActiveEntity
            },
            {
                $Type: 'UI.DataField',
                Value: modifiedAt
            },
            {
                $Type: 'UI.DataField',
                Value: modifiedBy
            }
        ]
    },
    FieldGroup #BasicData: {
        $Type: 'UI.FieldGroupType',
        Label: 'AdminInforamtion',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: ID,
                Label: 'ID'
            },
            {
                $Type: 'UI.DataField',
                Value: customerName,
                Label: 'customerName'
            },
            {
                $Type: 'UI.DataField',
                Value: orderNumber,
                Label: 'orderNumber'
            },
            {
                $Type: 'UI.DataField',
                Value: overallStatus,
                Label: 'overallStatus',
                Criticality: statusCriticality, // This adds the color!
                CriticalityRepresentation: #WithIcon // Optional: adds a small icon
            },
            {
                $Type: 'UI.DataField',
                Value: salesOrganization,
                Label: 'salesOrganization'
            },
            {
                $Type: 'UI.DataField',
                Value: totalAmount,
                Label: 'totalAmount'
            },
            {
                $Type: 'UI.DataField',
                Value: currency_code,
                Label: 'currency'
            }
        ]
    },
    Facets               : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Admin Information',
            Target: '@UI.FieldGroup#AdminData'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Basic Information',
            Target: '@UI.FieldGroup#BasicData'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Order Items',
            Target: 'Items/@UI.LineItem' 
        }
    ]

});

annotate SalesService.SalesItems with @(
    UI:{
     LineItem  : [
        { Value: itemNumber },
        { Value: product },
        { Value: quantity },
        { Value: uom },
        { Value: netAmount },
        { Value: taxAmount }
     ],
});

