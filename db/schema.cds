namespace my.salesapp;

using {
    managed,
    Currency
} from '@sap/cds/common';

entity SalesHeader : managed {
    key ID                : UUID;
        orderNumber       : String(10);
        customerName      : String;
        postingDate       : Date;
        salesOrganization : String(4);
        overallStatus     : String(20); // Criticality
        totalAmount       : Decimal(15, 2);
        currency          : Currency;
        statusCriticality : Integer;
        Items             : Composition of many SalesItems
                                on Items.parent = $self;
}

entity SalesItems : managed {
    key ID         : UUID;
        parent     : Association to SalesHeader;
        itemNumber : Integer;
        product    : String;
        quantity   : Integer;
        uom        : String(3);
        netAmount  : Decimal(15, 2);
        taxAmount  : Decimal(15, 2);
}
