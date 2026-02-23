using MasterFService as service from '../../srv/master/master-f-service';
annotate service.ZBZPF01T0001 with @(
    UI.LineItem : [
            { $Type : 'UI.DataField', Value : client },
            { $Type : 'UI.DataField', Value : sysid },
            { $Type : 'UI.DataField', Value : namedelaytime }
    ],
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            { $Type : 'UI.DataField', Value : client },
            { $Type : 'UI.DataField', Value : sysid },
            { $Type : 'UI.DataField', Value : namedelaytime }
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.HeaderInfo : {
        TypeName : 'ZBZPF01T0001',
        TypeNamePlural : 'ZBZPF01T0001 List',
        Title : { $Type : 'UI.DataField', Value : client }
    }
);