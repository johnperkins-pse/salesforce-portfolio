@isTest
global class AsanaTaskServiceMockSuccess implements HttpCalloutMock{
    global HTTPResponse respond(HTTPRequest req) {
        HttpResponse res = new HttpResponse() ;
        String body = '{ "DateTimeUTC":"/Date(1748978071865)/"}';
        res.setHeader('Content-Type', 'application/json');
        res.setBody(body);
        res.setStatusCode(200);
        return res;
    }
}