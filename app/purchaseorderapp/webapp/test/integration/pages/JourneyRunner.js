sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"madhu/app/purchaseorderapp/test/integration/pages/POsList",
	"madhu/app/purchaseorderapp/test/integration/pages/POsObjectPage",
	"madhu/app/purchaseorderapp/test/integration/pages/POItemsObjectPage"
], function (JourneyRunner, POsList, POsObjectPage, POItemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('madhu/app/purchaseorderapp') + '/test/flp.html#app-preview',
        pages: {
			onThePOsList: POsList,
			onThePOsObjectPage: POsObjectPage,
			onThePOItemsObjectPage: POItemsObjectPage
        },
        async: true
    });

    return runner;
});

