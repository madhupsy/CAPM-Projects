using { madhu.db.master,madhu.db.transaction  } from '../db/datamodels';


service MyService {
    function myFunction(msg:String) returns String;

    @readonly
    entity ReadEmployeeSet as projection on master.employees;
    @insertOnly
    entity InsertEmployeeSet as projection on master.employees;
    @updateOnly
    entity UpdateEmployeeSet as projection on master.employees;
    @deleteOnly
    entity DeleteEmployeeSet as projection on master.employees;
}