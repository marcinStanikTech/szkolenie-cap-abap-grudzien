using TravelService as service from '../../srv/service';
using from '@sap/cds/common';

annotate service.Trips with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'endDate',
                Value : endDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'startDate',
                Value : startDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'tripNumber',
                Value : tripNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'status_code',
                Value : status_code,
                Criticality : status.criticality,
                CriticalityRepresentation : #WithIcon,
            },
            {
                $Type : 'UI.DataField',
                Label : 'purpose',
                Value : purpose,
            },
            {
                $Type : 'UI.DataField',
                Label : 'isAbroad',
                Value : isAbroad,
            },
            {
                $Type : 'UI.DataField',
                Label : 'settlementCurrency_code',
                Value : settlementCurrency_code,
            },
            {
                $Type : 'UI.DataField',
                Value : employee_ID,
                Label : '{i18n>Employeeid}',
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Expenses',
            ID : 'Expenses',
            Target : 'expenses/@UI.LineItem#Expenses',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Cost Assignments',
            ID : 'CostAssignments',
            Target : 'costAssignments/@UI.LineItem#CostAssignments',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Attachment',
            ID : 'Attachment',
            Target : '@UI.FieldGroup#Attachment',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Tripnumber}',
            Value : tripNumber,
        },
        {
            $Type : 'UI.DataField',
            Label : 'status_code',
            Value : status_code,
            Criticality : status.criticality,
            CriticalityRepresentation : #WithIcon,
        },
        {
            $Type : 'UI.DataField',
            Label : 'purpose',
            Value : purpose,
        },
        {
            $Type : 'UI.DataField',
            Label : 'startDate',
            Value : startDate,
        },
        {
            $Type : 'UI.DataField',
            Label : 'endDate',
            Value : endDate,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'TravelService.submit',
            Label : 'submit',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'TravelService.EntityContainer/settleApproved',
            Label : '{i18n>Settleapproved}',
        },
    ],
    UI.SelectionFields : [
        isAbroad,
    ],
    UI.HeaderInfo : {
        TypeImageUrl : 'sap-icon://flight',
        TypeName : '',
        TypeNamePlural : '',
        Title : {
            $Type : 'UI.DataField',
            Value : purpose,
        },
    },
    UI.Identification : [
        {
            $Type : 'UI.DataFieldForActionGroup',
            Actions : [
                {
                    $Type : 'UI.DataFieldForAction',
                    Action : 'TravelService.approve',
                    Label : '{i18n>Approve}',
                },
                {
                    $Type : 'UI.DataFieldForAction',
                    Action : 'TravelService.reject',
                    Label : '{i18n>Reject}',
                },
                {
                    $Type : 'UI.DataFieldForAction',
                    Action : 'TravelService.submit',
                    Label : '{i18n>Submit}',
                },
            ],
            ID : 'StatusUpdate',
            Label : 'Status Update',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'TravelService.EntityContainer/getExchangeRate',
            Label : 'getExchangeRate',
        },
    ],
    UI.FieldGroup #Attachment : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : receipt,
                Label : 'receipt',
            },
        ],
    },
);

annotate service.Trips with {
    employee @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Employees',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : employee_ID,
                    ValueListProperty : 'ID',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'employeeNumber',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
        Common.Text : employee.name,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};

annotate service.Trips with {
    isAbroad @Common.Label : '{i18n>IsAbroad}'
};

annotate service.Expenses with @(
    UI.LineItem #Expenses : [
        {
            $Type : 'UI.DataField',
            Value : amount,
            Label : 'amount',
        },
        {
            $Type : 'UI.DataField',
            Value : currency_code,
        },
        {
            $Type : 'UI.DataField',
            Value : description,
            Label : 'description',
        },
        {
            $Type : 'UI.DataField',
            Value : exchangeRate,
            Label : 'exchangeRate',
        },
        {
            $Type : 'UI.DataField',
            Value : expenseDate,
            Label : 'expenseDate',
        },
        {
            $Type : 'UI.DataField',
            Value : expenseType,
            Label : 'expenseType',
        },
        {
            $Type : 'UI.DataField',
            Value : modifiedAt,
        },
        {
            $Type : 'UI.DataField',
            Value : modifiedBy,
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Basic Information',
            ID : 'BasicInformation',
            Target : '@UI.FieldGroup#BasicInformation',
        },
    ],
    UI.FieldGroup #BasicInformation : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : amount,
                Label : 'amount',
            },
            {
                $Type : 'UI.DataField',
                Value : expenseType,
                Label : 'expenseType',
            },
            {
                $Type : 'UI.DataField',
                Value : expenseDate,
                Label : 'expenseDate',
            },
            {
                $Type : 'UI.DataField',
                Value : exchangeRate,
                Label : 'exchangeRate',
            },
            {
                $Type : 'UI.DataField',
                Value : currency_code,
            },
            {
                $Type : 'UI.DataField',
                Value : description,
                Label : 'description',
            },
            {
                $Type : 'UI.DataField',
                Value : modifiedBy,
            },
            {
                $Type : 'UI.DataField',
                Value : modifiedAt,
            },
            {
                $Type : 'UI.DataField',
                Value : attachment,
                Label : 'attachment',
            },
        ],
    },
    UI.HeaderInfo : {
        Title : {
            $Type : 'UI.DataField',
            Value : description,
        },
        TypeName : '',
        TypeNamePlural : '',
        TypeImageUrl : 'sap-icon://travel-expense-report',
    },
    UI.FieldGroup #Attachments : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : receipt,
                Label : 'receipt',
            },
        ],
    },
);

annotate service.TripCostAssignments with @(
    UI.LineItem #CostAssignments : [
        {
            $Type : 'UI.DataField',
            Value : trip_ID,
            Label : 'trip_ID',
        },
        {
            $Type : 'UI.DataField',
            Value : sharePercent,
            Label : 'sharePercent',
        },
        {
            $Type : 'UI.DataField',
            Value : modifiedBy,
        },
    ]
);

annotate service.TripCostAssignments with {
    trip @Common.FieldControl : #ReadOnly
};

annotate service.Employees with {
    ID @(
        Common.Text : name,
        Common.Text.@UI.TextArrangement : #TextOnly,
)};

annotate service.Currencies with {
    code @(
        Common.Text : descr,
        Common.Text.@UI.TextArrangement : #TextOnly,
)};

annotate service.Trips with {
    settlementCurrency @Common.ValueListWithFixedValues : true
};

annotate service.Trips with {
    status @(
        Common.Text : status.name,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};

annotate service.Trips with {
    tripNumber @Common.FieldControl : #ReadOnly
};

