Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797261443;
	b=e1Y+1eeOvNJCbhZ05iFIKJi4yxKMVbl9/EdgBbsKbLIVhZwB6mt48UKn3lEViEiOhi9P
	 rbMi8Ku120r3IDxYb3g3KhvQJ1slZm8f/kY3E7gKrTV41leUgdBunsHSlGEUMEf/+mogY
	 CHt1Eug2VEyamECRD7XThl//nbBWLLOl4pIKXXsAQs76+bmeSya0ZyP1H1xjOBJbFOWvf
	 E98GK9riVhqL9BodAdOaKSUDnu0aw8n8SqJG6AXB8OovnY/MhB9C3sOEv6CAcNN9jWXNw
	 6y5m5TfX6V+rmwy7Hmw2cOrZ3cnOSYClMqAxaVE3xy4/3qMXOXJr/fTqTzU+DLUx3IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261443;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=OXO45DH4no3VIDXD29pbDIFVJtsZ3Ss1c1ryJ/2J+jY=;
	b=YqSnk11Imnr9CVuqFtO3iIJwKMi9xTnlo78hNQWawiYoCdhOZfMlc4B7aZNUUGT1IqZD
	 zLCCFZxeFRX+yBYK5mZWRGi70YK4HO1BG/x/PgoLkG3I5geQLIE2HwcUWDiXXA2eMRGkI
	 h3Ojt4nwx3ofyYy5ir69pIUdmswkU1Qel6aYo+SPwlCG9fbZY3PWNCJNDAA5gbf7vI4Ta
	 8lR5rI7M57MgfJyDkTffwGZ2iriejwpN2zds0vPfblfvwDzC/CsYl81NxD5DBo1bK/J0o
	 vDtqiWE0GoLkWMWm+AAaCb3W+9l7kQezbvzhuBSHptS8LVa1O7vsLPvJNsx47NEgODQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Szw9R05/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.30
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012030.outbound.protection.outlook.com [52.101.53.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46882606A31D;
	Mon, 14 Dec 2026 15:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46882606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Szw9R05/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jr0wCZla7KeG9+nUFtIsd+inL5HYnBHyX8z+ep4rViWUHZvJ2bI0yK8ATyr3SUXxazFMXAW1zeOUiiHolTOmogbX2GQN3LqWkRddxiVne4bg2hMpZUGSJ2bYNlFE5um+L+mxMMzLhDdYJk7glJW1QmyXMcd3qH298A03+4kPwhax9Vfd8v00Fr/8GzRnYtTN2mKBRGUNO8O/2MPvuXMTqJK9CLMTmM2Q8rHPskHDkLLoDwZsDzbsOLIYJYIF4RaOreB9Us5CCYp6V+lOMqgVlxVcdUW0w1+9LXD8thLn9IJ+WS1jfEwazq+UdB2yPcGB8Y6ffM/pzZP4dd2MPKBXFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OXO45DH4no3VIDXD29pbDIFVJtsZ3Ss1c1ryJ/2J+jY=;
 b=rxrNE+EhI3PlWrFt3CUUGmeecGQwdexoNECqVzaFg7OjmG6LQnUrKXmjp6JBsZ4uL7chCxuvNnLfzx+UtrvYBhYCLic0+dN5rpRavRsC7Xzs32JB/ljKBlKm5H3zAGXaj0bbilcV/ICckQbY1/IjmkQd34rHNoGSLsKmtyyTmwK816wypQjWUw+bkCqFunDoUjhGWSuIoB8dVX+d3QdPBEYkSXka/On90vq9z9VAUGohCoyAeGpA43Oe8dUvg6vQlQHWLH8rqQ+72od2js/xJDuBvhHAsm3C2rshz5aAWvkbcIrMJYIlOlWfwo6Bm509xpfQk/vGUZqO62CeMTRmZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OXO45DH4no3VIDXD29pbDIFVJtsZ3Ss1c1ryJ/2J+jY=;
 b=Szw9R05/Y0K61G0yGipMPgNpPwzySn/5x0F5iratoXaKNlV1z2v4Fbi684uvvf53FLJuoOn1Pru/LQx6MOW/lwAz9ck8jUZT9AQWZjGDrAYkMbkpF+7tHsfsVf1jpC7XyVQzL++9VV7npE9R+6pzsJtXY2g7xckPEP1PwZgHCn2BSmMjJEwWsp4plZ3iGXrY0suVaQ/enfT/8MwC9nNpmZA/YC39JMdezAvodXwAvqEOOO88JkDCX3X+42tun4L00nNnLNQbeCazczDmlYBmPjAdoRIMxDEV2rffP4DoY3fa7H1n/Q1ssNEGEipKViVwxY6ZAQ9V8hRyVI1lwKjy0g==
Received: from MW4PR12MB6777.namprd12.prod.outlook.com (2603:10b6:303:1e9::17)
 by MN0PR12MB6245.namprd12.prod.outlook.com (2603:10b6:208:3c3::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 15:17:04 +0000
Received: from MW4PR12MB6777.namprd12.prod.outlook.com
 ([fe80::2833:3b27:7d07:763c]) by MW4PR12MB6777.namprd12.prod.outlook.com
 ([fe80::2833:3b27:7d07:763c%4]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 15:17:03 +0000
From: Besar Wicaksono <bwicaksono@nvidia.com>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
CC: "will@kernel.org" <will@kernel.org>, "mark.rutland@arm.com"
	<mark.rutland@arm.com>, "jonathan.cameron@huawei.com"
	<jonathan.cameron@huawei.com>, "ilkka@os.amperecomputing.com"
	<ilkka@os.amperecomputing.com>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-tegra@vger.kernel.org"
	<linux-tegra@vger.kernel.org>, "linux-perf-users@vger.kernel.org"
	<linux-perf-users@vger.kernel.org>
Subject: RE: [PATCH v3 7/8] perf: add NVIDIA Tegra410 C2C PMU
Thread-Topic: [PATCH v3 7/8] perf: add NVIDIA Tegra410 C2C PMU
Thread-Index: AQHcuy3eSukE9sLCbUugatYxp4d0GbddrLQAgACWzMA=
Date: Mon, 14 Dec 2026 15:17:03 +0000
Message-ID:
 <MW4PR12MB67772B1F1F463C4FD5EA83EAA0502@MW4PR12MB6777.namprd12.prod.outlook.com>
References: <20260324012952.1923296-8-bwicaksono@nvidia.com>
 <20261214060826.1564381-1-jiangtianfeng@linux.alibaba.com>
In-Reply-To: <20261214060826.1564381-1-jiangtianfeng@linux.alibaba.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR12MB6777:EE_|MN0PR12MB6245:EE_
x-ms-office365-filtering-correlation-id: 8c66b091-9c9f-4c38-72b2-08df59f54f13
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|4143699003|38070700021|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info:
 fLEyZO49FVESppHmlg1mhBUXbEJdAnImYzf6TVCbcHYTwQAtr4RVdU4Udl86SnbPs1mdtKyI8++2nDtts6wWooCakevwLXVVNCHXa/Wy6uD1rerfujVm1+VjHIhRJWOaGlLTgoJh8AQJGEwXj/PCrgr0UCULLcNRhSSrET/wGt+2WKcDQhOKJazmrRerg7/viJVrh2fUA2T3wuIhhZ8tetidQ+3zcaUkFstJkFJuNHLhZkRRGH4UGQdjdGNR1vEs1OhQZr4vTjtyWqAjhWRBk9XpelZVZ4N7Zu2dq6SZ1U0SgyafamqhK+cgjKoCoA6zTeOSR0D0Dk0XwymW2VJmnfHJzzsyQDIBqoXTuiL2yRx3s1rDdJo0KjfHDGxenCBMU6g6oMHJOapH8touiF5Jq1p6YYA66NrNgjJs9uOD/vUmfViHCRIOciNQp1hz1aizPBD8VpywSUz9n2PaVxfgQo7x1pRfN91jN3tNo6QgvwcFUpnuDEEznGq1YGBH5XpdyGePCBpm9NSrMx+bowknjpAj8gbZ1eQrnSOBKudZsltCLky7ZXfsalb5uiqeUun7Te7deuG/LH71PjRyvvEZtrJe6X+nPk9z2X2p/xiFJQLa2dcafaQ49tKd9n/UhIfPQPzU2Wkn7Y60PrA4YVrvRfvpEwkilXu1srS8jqdBYpdR3QgLIjRfO7nZahP3AdakuGSxf9D46E1JcCewJhuHO8Sd400ra+PvGRlq9MCqk6k=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6777.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(38070700021)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RUJabzZiNDRpelNDQ2hSdTV6Y1lRQXJyZ3E0SGdLOU5CQXBUZmYycjh6OWlj?=
 =?utf-8?B?TnJwV09sUmtSdlJYUHd6NlJYdm5pNHNRZGJ1SVNyVkRVR2U5RDN0OG9IaFk5?=
 =?utf-8?B?anNpVzYrU2RCdWhkL2tzYlF5ZzlrUEZpc2Ruck1Pai9HNDU1aFpHSkdWZDhR?=
 =?utf-8?B?UUZXU2IwSHBneUF3TmJMWXpuWFp0S1RtQVpWRE52RDdwU09YT3hKNTcwRzlP?=
 =?utf-8?B?M1FiWDFyWCtXM0gzQm1IK05FZVdJbWRlN0FOQjc3RXovK2gzR1lQR0pSeHdM?=
 =?utf-8?B?aVREWlltREdvZDV6cG14V0luSWxsN3dHbXg4U3hvUXpYanRQbmJ1aTZ2akh6?=
 =?utf-8?B?bk5OUUM0OGZITDhIQlBDSDIxYU5KTjRnMWtYS1dYVCtWUlFCclkxRXdHQUk0?=
 =?utf-8?B?N3pyUEhIcW1XcVpvRkF4VndyV1FoSm0yZnQyK1pseVJWdkdrYlRRNWV0TmhB?=
 =?utf-8?B?T0hTaDh2SzNPblQra3RmTkxWQ2IzNlRibzlIdjBjanZGVElQd0t1WStZK1NV?=
 =?utf-8?B?dC9xb1RUVTB5SlRRcnFvcHllMTVyaUpwVERLaGpmVU5wMm5JcEZuWitPVlFx?=
 =?utf-8?B?NnIyZ1pWY1lBL1ZzRzcvbndxYW9IbEVkT0RnZ01CK0tpcVIzVXBMQ1IxQjFZ?=
 =?utf-8?B?NFdIcWJBOHJmZWlITWQyUjFDc1ZmaVhsWCs3RTJLQ1dZVWk4eHdoVWtmcmpE?=
 =?utf-8?B?OFRSSHZRNUI2UUMxN1dNUVY4ZjFxeEhoNkZ4bzM0RlpOSWNEQnMrY1BjUGox?=
 =?utf-8?B?SGJVbXI3MGhkek5oSHM3T1I1U3hxdGNjZnBNZk0vYUtERUZFTVRRTlRsSlRq?=
 =?utf-8?B?NXBkR0g4UkF6OVF4L2JXMEJkR3JLa2lrVFp5UlprRGdsRkJMK3g5NUhGeFIr?=
 =?utf-8?B?bU9OSkFqWW9aekpMZ0NYcWRmR1UxZjEzYjZBcnV5aXovaUtad3hIR1ZCelBi?=
 =?utf-8?B?dWhGZGYzVktWRzhUU0FTTnFHczkxa2hvVXcxd3UxcnVLSFBxU1hjbHptU0hU?=
 =?utf-8?B?UFJEQVlpVzZwRjVHcllZM3hFZExPNXVMNFVMTVUyQm5GSmZwemJNeFBEd3lh?=
 =?utf-8?B?ZndkWFBqNnh0bE0rbWVnbnk0aWxBMytlcVJ2S2xOaURzYmo2NVpRM1lKUXFx?=
 =?utf-8?B?RmQxbVFUVmdQbWJ4b3lsOFBZeDc3cjBFMlR1a0NtZ1FmS3V4a25MaFBlNHpU?=
 =?utf-8?B?QTJzaDJQY3RpUWxUZFJJZ3MxQlU2VGZDTTB2YTNkVnFKYjhCamhncHlHbkZJ?=
 =?utf-8?B?enZQYlVySHRMS3NYRERGdWlvVUhNa040dVRGazRFYUJwVkFGZGY4SDJQOXNO?=
 =?utf-8?B?MDdrcmFlM2NSNkdOYUovVmJ4R3ROMGRSVzh3SnQ4OUlqeGN0MU1QS1BodzJx?=
 =?utf-8?B?V0dxam9zcnV5THVjUXlSd0IvUkR6TWowSldFUkFvWUVFU0tSV0IrTlFtZ1lO?=
 =?utf-8?B?a20wNFRNV2Z4U3VtMm9KUEVXclU4cGVURDVJK2JwY2szQlBZMFVGdlY5L2Vk?=
 =?utf-8?B?Q0VjZUlpODZGODR2dlA5Nnkxdjlyb1U5eWg1Z01iemlEankzR1RnYUVPRkRN?=
 =?utf-8?B?ZytQd0ZabWd3b3hiSTJRQzFucGNLVFhjbHJDZmQvcS9tNnJFV05CQUFDRE1Y?=
 =?utf-8?B?akptM1FCdW9TWUxQamxmU1VwaXFBUmVhai9CSzRZTUhqYlBOTjhPcURBVjQx?=
 =?utf-8?B?Vy8vcHVSbE1aN0g0Mm0yOWRsYzdVV1VSVEE1Q0h6aDhDOVVqUUkvVlB1Q1pY?=
 =?utf-8?B?VCsvb3dFQUhtVG1NWXFzQzVJUVNKbkZNa2E0OHJmMEl6T1ZqUjN3Q3ZNNmgy?=
 =?utf-8?B?QmFrclJubW1YdWc0KzVoU0xYa1pkOGZicm8zZXhRY3VCaDZhdzZ0YXJyNW5t?=
 =?utf-8?B?VGYxQmpxdUJ0anVnT3RBb0JlanFsakdrenJ3UU1VQnRERmVSaFQzdkcvWTMz?=
 =?utf-8?B?Q1pJRmVEQ3BmVVY5UGFNTUVMQVljOFNLZVh3WHoxTzBYL1pzenhIR095dzZF?=
 =?utf-8?B?VEcybThLZW4rNkwvMDJCdUZzdGpjZWlLUnNrSmFibjVHVnAwalU1Q2hub0l6?=
 =?utf-8?B?NEN5OE0zbzdNN1BiajVJeG90cWpRbWp3eFpDT1BIeExmZlZYUU9XMS91T0pj?=
 =?utf-8?B?WmFZc3hvaCtVNGxvK2UvVC9CRDNFQ1J3Y2dWZmRPendVWGJ4MTBYUnBGYVk4?=
 =?utf-8?B?b2FtYkVhVnVRcW5uaGRDS01iMUhmSTdPNkJUcGN5ZjRvTmRBZVRjWWpQSUZo?=
 =?utf-8?B?cTR0eUswZkIzakxpWml6emhMTlgzTEQrOEZLZTdZUTFOY1huK1dQS3VEdzlO?=
 =?utf-8?B?MU9NTGcwT2hBc1pjdnNxZTdheTJlbUhsREoxVmlSbWJLNkY4cGVtZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6777.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c66b091-9c9f-4c38-72b2-08df59f54f13
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 15:17:03.8391
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PuOXJAUWBfq2eVBARjyQ+PGWuJLQ1TsvcWRVdpbpwNppYAKOYzNS+3JtNoWK58FvFXkwVr5wLhzVB36BEZQNgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6245

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogSmlhbmd0aWFuIEZlbmcg
PGppYW5ndGlhbmZlbmdAbGludXguYWxpYmFiYS5jb20+DQo+IFNlbnQ6IE1vbmRheSwgRGVjZW1i
ZXIgMTQsIDIwMjYgNjowOCBBTQ0KPiBUbzogQmVzYXIgV2ljYWtzb25vIDxid2ljYWtzb25vQG52
aWRpYS5jb20+DQo+IENjOiB3aWxsQGtlcm5lbC5vcmc7IG1hcmsucnV0bGFuZEBhcm0uY29tOw0K
PiBqb25hdGhhbi5jYW1lcm9uQGh1YXdlaS5jb207IGlsa2thQG9zLmFtcGVyZWNvbXB1dGluZy5j
b207IGxpbnV4LQ0KPiBhcm0ta2VybmVsQGxpc3RzLmluZnJhZGVhZC5vcmc7IGxpbnV4LWtlcm5l
bEB2Z2VyLmtlcm5lbC5vcmc7IGxpbnV4LQ0KPiB0ZWdyYUB2Z2VyLmtlcm5lbC5vcmc7IGxpbnV4
LXBlcmYtdXNlcnNAdmdlci5rZXJuZWwub3JnOyBKaWFuZ3RpYW4gRmVuZw0KPiA8amlhbmd0aWFu
ZmVuZ0BsaW51eC5hbGliYWJhLmNvbT4NCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2MyA3LzhdIHBl
cmY6IGFkZCBOVklESUEgVGVncmE0MTAgQzJDIFBNVQ0KPg0KPiBIaSBCZXNhciwNCj4gDQo+IFdo
aWxlIHJldmlld2luZyB0aGUgQzJDIGNvdW50ZXIgZGVmaW5pdGlvbnMgaW4gY3VycmVudCBtYWlu
bGluZSwgSSBmb3VuZA0KPiBhbiBhcHBhcmVudCBvdmVybGFwIGJldHdlZW4gSU5fV1JfUkVRIGFu
ZCBPVVRfU1RBVFVTOg0KPiANCj4gI2RlZmluZSBDMkNfSU5fV1JfUkVRX0NOVFIgMHg4OGMNCj4g
I2RlZmluZSBDMkNfT1VUX1NUQVRVUyAgICAgMHg4OTANCj4gDQo+IG52X2MyY19wbXVfcmVhZF9j
b3VudGVyKCkgcGFzc2VzIEMyQ19JTl9XUl9SRVFfQ05UUiB0bw0KPiByZWFkX3JlZzY0X2hpbG9o
aSgpLCB3aGljaCByZWFkcyB0aGUgaGlnaCBkd29yZCBmcm9tIGFkZHIgKyA0LiBGb3INCj4gSU5f
V1JfUkVRLCB0aGF0IGlzIDB4ODkwLCB3aGljaCBudl9jMmNfcG11X2NoZWNrX3N0YXR1cygpIGFs
c28gcmVhZHMgYXMNCj4gQzJDX09VVF9TVEFUVVMuDQo+IA0KPiBDb3VsZCB5b3UgcGxlYXNlIGNs
YXJpZnkgdGhlIGFjdHVhbCByZWdpc3RlciBsYXlvdXQ/DQo+IA0KPiAxLiBJcyBJTl9XUl9SRVEg
YSAzMi1iaXQgY291bnRlciwgdW5saWtlIHRoZSBvdGhlciBldmVudCBjb3VudGVycz8NCj4gMi4g
SWYgaXQgaXMgNjQtYml0LCB3aGVyZSBpcyBpdHMgaGlnaCBkd29yZCBsb2NhdGVkPw0KPiAzLiBJ
cyB0aGUgc2hhcmluZyBvZiAweDg5MCB3aXRoIE9VVF9TVEFUVVMgaW50ZW50aW9uYWwsIG9yIGlz
IG9uZSBvZiB0aGUNCj4gICAgb2Zmc2V0cyBpbmNvcnJlY3Q/DQo+IA0KPiBUaGUgYWRqYWNlbnQg
ZXZlbnQgY291bnRlcnMgYXJlIHNwYWNlZCBmb3IgNjQtYml0IGFjY2Vzc2VzLCBidXQgSU5fV1Jf
UkVRDQo+IGhhcyBvbmx5IGZvdXIgYnl0ZXMgYmVmb3JlIE9VVF9TVEFUVVMuIFdpdGhvdXQgdGhl
IGhhcmR3YXJlIHJlZ2lzdGVyDQo+IHNwZWNpZmljYXRpb24sIGl0IGlzIG5vdCBjbGVhciB3aGV0
aGVyIHRoZSBjb3VudGVyIHdpZHRoIG9yIG9uZSBvZiB0aGUNCj4gb2Zmc2V0cyBzaG91bGQgYmUg
Y2hhbmdlZC4NCg0KSGkgSmlhbmd0aWFuLA0KDQpUaGFua3MgZm9yIGNhdGNoaW5nIHRoaXMuIEl0
J3MgYSBtaXN0YWtlIG9uIG15IHBhcnQuIEMyQ19JTl9XUl9SRVFfQ05UUg0KaXMgaW5kZWVkIGEg
NjQtYml0IGNvdW50ZXIgd2l0aCBpdHMgbG93IGFuZCBoaWdoIGhhbHZlcyBhZGphY2VudCAoMHg4
OGMNCmFuZCAweDg5MCksIHNvIHRoYXQgb2Zmc2V0IGlzIGNvcnJlY3QuIFRoZSBDMkNfT1VUX1NU
QVRVUyBvZmZzZXQgc2hvdWxkIGJlDQoweDg5NC4NCg0KPiANCj4gSSBhbSBub3QgcHJvcG9zaW5n
IGFuIG9mZnNldCBvciB3aWR0aCBjaGFuZ2Ugd2l0aG91dCBkb2N1bWVudGF0aW9uLiBJZg0KPiB0
aGUgc3BlY2lmaWNhdGlvbiBjYW5ub3QgYmUgc2hhcmVkLCBhbiBhdXRob3JpdGF0aXZlIGNvbmZp
cm1hdGlvbiBvZiB0aGUNCj4gcG9pbnRzIGFib3ZlIHdvdWxkIGFsc28gYmUgaGVscGZ1bC4gT25j
ZSB0aGUgaW50ZW5kZWQgbGF5b3V0IGlzIGNsZWFyLA0KPiBJIGNhbiBoZWxwIHByZXBhcmUgYSBj
b3JyZXNwb25kaW5nIGZpeC4NCg0KUGxlYXNlIGdvIGFoZWFkIHdpdGggdGhlIHBhdGNoLCBJJ20g
aGFwcHkgdG8gcmV2aWV3IGl0Lg0KDQpUaGFua3MsDQpCZXNhcg0KDQo+IA0KPiBUaGFua3MsDQo+
IEppYW5ndGlhbg0K
