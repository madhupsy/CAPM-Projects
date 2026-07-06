using { madhu.db.CDSViews } from '../db/CDSViews';


service CDSService @(path: '/CDSServices') {

    entity POWorklist as projection on CDSViews.POWorklist;
    entity ProdyuctOrders as projection on CDSViews.productViewSub;
    entity ProductAggregation as projection on CDSViews.CProductValuesView;

}