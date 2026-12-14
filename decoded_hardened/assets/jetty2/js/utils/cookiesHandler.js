function setCookie(name, value) {
	if (window.localStorage) {
		localStorage.setItem(name, value);
	} else {
		var days = 30;
		var exp = new Date();
		exp.setTime(exp.getTime() + days * 24 * 60 * 60 * 1000);
		document.cookie = name + "=" + encodeURIComponent(value) + ";expires=" + exp.toGMTString() + ";path=/;SameSite=Strict";
	}
}

function getCookie(name) {
	var l = null, arr = null;
	if (window.localStorage) {
		l = localStorage.getItem(name);
	} else {
		arr = document.cookie.match(new RegExp("(^| )" + name + "=([^;]*)(;|$)"));
	}
	if (l !== null && l !== "") {
		return l;
	}
	if (arr != null) {
		return decodeURIComponent(arr[2]);
	}
	return null;
}

function delCookie(name) {
	if (window.localStorage) {
		localStorage.removeItem(name);
	}
	var exp = new Date();
	exp.setTime(exp.getTime() - 1);
	document.cookie = name + "=;expires=" + exp.toGMTString() + ";path=/";
}

function requset(name) {
	var reg = new RegExp("(^|&)" + name + "=([^&]*)(&|$)");
	var r = window.location.search.substr(1).match(reg);
	if (r != null) {
		return decodeURIComponent(r[2]);
	}
	return null;
}
