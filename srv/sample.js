
const cds = require("@sap/cds");
const { UPDATE } = require("@sap/cds/lib/ql/cds-ql");
const { employees } = cds.entities("madhu.db.master");

const MyService = function (srv) {
    srv.on("myFunction", (req, res) => {
        return "Hello " + req.data.msg;
    })

    srv.on("READ", "ReadEmployeeSet", async (req, res) => {
        var results = []

        // hard coded data
        // results.push({ "ID": "02BD2137-0890-1EEA-A6C2-BB55C19787FB", "nameFirst": "Madhu" });

        // cds query language (look at the capm documentation for more details)
        // results = await cds.tx(req).run(SELECT.from(employees).limit(10));

        //cds queries to read a single record with where
        // results = await cds.tx(req).run(SELECT.from(employees).where({ "ID": "02BD2137-0890-1EEA-A6C2-BB55C19787FB","nameFirst": "Madhu" }));

        // ID need to be passed in the url; for example: http://localhost:4004/myService/ReadEmployeeSet(ID='02BD2137-0890-1EEA-A6C2-BB55C19787FB')
        var whereCondition = req.data;
        if(whereCondition.hasOwnProperty("ID")){
            results = await cds.tx(req).run(SELECT.from(employees).where(whereCondition));
        }else{
            results = await cds.tx(req).run(SELECT.from(employees).limit(3));
        }
        return results;
    })

    srv.on("CREATE", "InsertEmployeeSet", async (req, res) => {
        console.log(req.data);

        let returnData = await cds.tx(req).run(INSERT.into(employees).entries(req.data))
            .then((resolve, reject) => {
                if (typeof (resolve) !== undefined) {
                    return req.data;
                } else {
                    req.error(500, "There was an Error while Inserting the data");
                }
            }).catch((err) => {
                req.error(500, "There was an Error while Inserting the data: " + err);
            });

        return returnData;
    });


    srv.on("UPDATE", "UpdateEmployeeSet", async (req, res) => {
        console.log(req.data);

        const { ID, nameFirst, nameLast } = req.data;
        let returnData = await cds.tx(req).run(
            // UPDATE(employees).with(
            //     nameFirst = req.data.nameFirst,
            // ).where({ ID: req.data.ID }),

            // UPDATE(employees).with(
            //     nameLast = req.data.nameLast,
            // ).where({ ID: req.data.ID })

            UPDATE(employees)
                .with({ nameFirst, nameLast })  // ✅ Single update, proper object
                .where({ ID })


        ).then((resolve, reject) => {
            if (typeof (resolve) !== undefined) {
                return req.data;
            } else {
                req.error(500, "There was an Error while Updating the data");
            }
        }).catch((err) => {
            req.error(500, "There was an Error while Updating the data: " + err);
        });

        return returnData;
    });



    srv.on("DELETE", "DeleteEmployeeSet", async (req, res) => {
        console.log(req.data);

        const { ID, nameFirst, nameLast } = req.data;
        let returnData = await cds.tx(req).run(
            DELETE(employees)
                .where({ ID })
        ).then((resolve, reject) => {
            if (typeof (resolve) !== undefined) {
                return req.data;
            } else {
                req.error(500, "There was an Error while deleting the data");
            }
        }).catch((err) => {
            req.error(500, "There was an Error while deleting the data: " + err);
        });

        return returnData;
    });




    // srv.on("READ","ReadEmployeeSet", async (req,res)=>{
    //     const db = await cds.connect.to("db");
    //     const tx = db.transaction(req);
    //     const result = await tx.run(SELECT.from("madhu.db.master.employees"));
    //     return result;
    // });

    // srv.on("INSERT","InsertEmployeeSet", async (req,res)=>{
    //     // const db = await cds.connect.to("db");
    //     // const tx = db.transaction(req);
    //     const result = await cds.tx().run(INSERT.into("madhu.db.master.employees").entries(req.data));
    //     return result;
    // });

}

module.exports = MyService;