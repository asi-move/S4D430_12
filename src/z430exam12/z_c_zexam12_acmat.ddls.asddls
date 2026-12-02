@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Materialbestand Projection'
@Metadata.ignorePropagatedAnnotations: false
@UI.headerInfo:{ typeName: 'Materialbestand', typeNamePlural: 'Materialbestände'}
define root view entity z_c_zexam12_acmat 
    provider contract transactional_query
    as projection on z_r_zexam12_acmat
{
    @UI.facet: [{ id: 'Material', purpose: #STANDARD, type:  #IDENTIFICATION_REFERENCE, label: 'Materialdaten', position: 10 }]
    @UI.lineItem: [{ position: 10, label: 'Material-ID'  }]
    @UI.identification: [{ position: 10, label: 'Material-ID'  }]
    @UI.selectionField: [{ position: 10  }]
    key Matid,
    
    @UI.lineItem: [{position: 20,label: 'Werkslager'  }]
    @UI.identification: [{ position: 20,label: 'Werkslager'  }]
    @UI.selectionField: [{ position: 20 }]
    FactoryWarehouse,
    
    @UI.lineItem: [ { position: 30, label: 'Lagerbestand' } ]
    @UI.identification: [ { position: 30, label: 'Lagerbestand' } ]
    QuantWarehouse,
    
    UnitMeas
//    _association_name // Make association public
}
