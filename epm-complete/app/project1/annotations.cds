using { PurchasingService } from '../../srv/purchasing-service';

annotate PurchasingService.PurchaseOrders with @UI: {

  SelectionFields: [
    poNumber,
    status,
    supplier_ID,
    orderDate
  ],

  LineItem: [
    { Value: poNumber, Label: 'PO Number' },
    { Value: supplier.name, Label: 'Supplier' },
    { Value: orderDate, Label: 'Order Date' },
    { Value: totalAmount, Label: 'Total Amount' },
    { Value: taxAmount, Label: 'Tax Amount' },
    { Value: netAmount, Label: 'Net Amount' },
    { Value: currency_code, Label: 'Currency' },
    { Value: status, Label: 'Status',Criticality: statusCriticality }
  ],

  HeaderInfo: {
    TypeName: 'Purchase Order',
    TypeNamePlural: 'Purchase Orders',
    Title: { Value: poNumber },
    Description: { Value: supplier.name }
  },

  Facets: [
    {
      $Type: 'UI.ReferenceFacet',
      Target: '@UI.FieldGroup#General',
      Label: 'General Information'
    },
    {
      $Type: 'UI.ReferenceFacet',
      Target: 'items/@UI.LineItem',
      Label: 'Purchase Order Items'
    }
  ],

  FieldGroup#General: {
    Data: [
      { Value: poNumber, Label: 'PO Number' },
      { Value: supplier_ID, Label: 'Supplier' },
      { Value: orderDate, Label: 'Order Date' },
      { Value: totalAmount, Label: 'Total Amount' },
      { Value: taxAmount, Label: 'Tax Amount' },
      { Value: netAmount, Label: 'Net Amount' },
      { Value: currency_code, Label: 'Currency' },
      { Value: status, Label: 'Status' }
    ]
  },

  Identification: [
    {
      $Type: 'UI.DataFieldForAction',
      Action: 'PurchasingService.submit',
      Label: 'Submit'
    },
    {
      $Type: 'UI.DataFieldForAction',
      Action: 'PurchasingService.approve',
      Label: 'Approve'
    },
    {
      $Type: 'UI.DataFieldForAction',
      Action: 'PurchasingService.reject',
      Label: 'Reject'
    },
    {
      $Type: 'UI.DataFieldForAction',
      Action: 'PurchasingService.receive',
      Label: 'Receive'
    }
  ]
};

annotate PurchasingService.PurchaseOrderItems with @UI: {

  LineItem: [
    { Value: product.name, Label: 'Product' },
    { Value: quantity, Label: 'Quantity' },
    { Value: unitPrice, Label: 'Unit Price' }
  ],

  HeaderInfo: {
    TypeName: 'PO Item',
    TypeNamePlural: 'PO Items',
    Title: { Value: product.name },
    Description: { Value: quantity }
  },

  Facets: [
    {
      $Type: 'UI.ReferenceFacet',
      Target: '@UI.FieldGroup#ItemDetail',
      Label: 'Item Details'
    }
  ],

  FieldGroup#ItemDetail: {
    Data: [
      { Value: product_ID, Label: 'Product' },
      { Value: quantity, Label: 'Quantity' },
      { Value: unitPrice, Label: 'Unit Price' }
    ]
  }
};
annotate PurchasingService.PurchaseOrders with {
    poNumber @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'PurchaseOrders',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : poNumber,
                    ValueListProperty : 'poNumber',
                },
            ],
            Label : 'PONumber',
        },
        Common.ValueListWithFixedValues : true,
)};

annotate PurchasingService.PurchaseOrders with {
    status @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'PurchaseOrders',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : status,
                    ValueListProperty : 'status',
                },
            ],
            Label : 'status',
        },
        Common.ValueListWithFixedValues : true,
)};

annotate PurchasingService.PurchaseOrders with {
    supplier @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Suppliers',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    associationValue : supplier,
                    LocalDataProperty : supplier_ID,
                    ValueListProperty : 'ID',
                },
            ],
            Label : 'supplierID',
        },
        Common.ValueListWithFixedValues : true,
)};

annotate PurchasingService.PurchaseOrders with {
    orderDate @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'PurchaseOrders',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : orderDate,
                    ValueListProperty : 'orderDate',
                },
            ],
            Label : 'orderDate',
        },
        Common.ValueListWithFixedValues : true,
)};

// When item quantity or price changes → recalculate line total
annotate PurchasingService.PurchaseOrderItems with @(
  Common.SideEffects: {
    SourceProperties: ['quantity', 'unitPrice'],
    TargetProperties: ['totalPrice']
  }
);

// When items change → recalculate PO total
annotate PurchasingService.PurchaseOrders with @(
  Common.SideEffects#TotalRefresh: {
    SourceEntities: ['items'],
    TargetProperties: ['totalAmount']
  }
);

annotate PurchasingService.PurchaseOrders with {
  poNumber     @title: 'PO Number';
  status       @title: 'Status';
  priority     @title: 'Priority';
  totalAmount  @title: 'Total Amount';
  orderDate    @title: 'Order Date';
  expectedDate @title: 'Expected Delivery';
  notes        @title: 'Notes'  @UI.MultiLineText;
};

annotate PurchasingService.PurchaseOrders with {
  poNumber @Common.FieldControl: poNumberEditable;
  supplier @Common.FieldControl: supplierEditable;
};

