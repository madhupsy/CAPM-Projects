module.exports = cds.service.impl(async function () {
    const { employeeSet, POs } = this.entities;

    this.before('UPDATE', employeeSet, async (req, res) => {
        console.log(req.data.salaryAmount);

        if (parseFloat(req.data.salaryAmount) >= 1000000) {
            req.error(500, 'Salary amount must be less than 1 million');
        }
    });


    this.on("boost", async (req) => {
        // Implementation for boost action
        try {
            const ID = req.params[0].ID;
            console.log("PO with ID: " + ID + " is boosted");

            const tx = cds.tx(req);
            await tx.run(
                UPDATE(POs)
                    .with({ GROSS_AMOUNT: { "+=": 20000 }, NOTE: "Boosted" })
                    .where({ ID: ID })  // ✅ proper object form
            );
            const updatedPO = await tx.run(
                SELECT.one(POs).where({ ID: ID })
            );

            return req.reply(updatedPO);;
        } catch (error) {
            return "Error boosting the PO: " + error.toString();
        }
    });

    this.on("largestOrder", async (req) => {
        // Implementation for boost action
        try {
            // const ID = req.param[0];
            console.log("PO with ID :" + " is boosted");
            const tx = cds.tx(req);
            const reply = await tx.read(POs).orderBy({
                GROSS_AMOUNT: 'desc'
            }).limit(1);
            return reply;
        } catch (error) {
            return "Error boosting the PO: " + error.toString();
        }
    });
});