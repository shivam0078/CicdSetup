({
	invoke : function(component, event, helper) {
		const retUrl = component.get('v.url');
        console.log('retUrl '+retUrl);
		const redirect = $A.get('e.force:navigateToURL');
		redirect.setParams({
			url: retUrl
		});
        console.log('In Aura ==>'+redirect);
		redirect.fire();
         console.log('In Aura ==>1'+redirect);
	}
})