Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.159.32
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796694722;
	b=NKVAVYtQAJWDOqCxs1oJn6dsPLPw7nda99Nzof/CV0tkay4J9cw/ypsbubjmvuj0ipTq
	 CqicFHZNlarRgOYQR82Q3RbJyRNj0DpN+iOELgD7CTVr0JUXn6hPLbIdYCPS9qX3JbP3P
	 aIJG76dCZIm/XA59e+D3yinv7JKfJ714IOZvKAqgupTuyOaFpC3STcLYxQs28zgddpEln
	 gcjy1aNE+DPJOskSN3FNtZjBfS0DWuKb+M7wzarkvPefQPpgaLkUv83r6yE6wzxZ+MeR2
	 AtClis+dxSE+q4Ne0Jvjyg6CBoAOoI/JXXT8s0K7OgDJEhXtObdtb9+l2Hy1UDnr4gA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694722;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 Authentication-Results-Original:x-ms-traffictypediagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:x-checkrecipientrouted:nodisclaimer:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=PHad+S0WPxFLQ3CVfW+TRl5IL6lpHTbb+bjsG5oAIMU=;
	b=FLDT+48OJs9/rGhhnrhWOKvelQ3Vl39IhJj+HPUS1AUZnFF0VoGQIIRJ1hYpw+1tqvVN
	 cPoCJrHviy14MAclF9ZbOpC5RXqSqf85XtCbhXNvUf+AHRZ8q/DDi7QAllMtVP5sQgl02
	 zSIlTJytWLV02n4K4GNONn6R7yN0nsspKgkXYQqj9yUkG2hy/GXgWqT5nuXGrRAeCElAW
	 eLqaEViCw58o6tpihTTq363ODnGT69X1fp87+4T6O2hz5nbh4P0EBThUrRuIH1d02YsZg
	 HzIJNprHaRjMvodAq/fw/wtZsl3CWGfOSDVs6aDC931ucfZ5DJCEl4tVoE8z7uTdqvQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=PdqWg621;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=PdqWg621;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.159.32
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013032.outbound.protection.outlook.com [40.107.159.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CEA606A335;
	Tue,  8 Dec 2026 01:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CEA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=PdqWg621;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=PdqWg621
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=x0q2wzXtDXGAn5KZvQ9HLKFytTzT4sbhAFvg5vlqLyb9PHPYhUu5C8EC6n6jmmE9QRk8RwUyOiwuY9CEGNzehrOaDK+oFYjioxg3tc938MB5XSfdlZald8Scrp47slP++sylUKHHFQoud8jeddSjnRKZbR4RK7csBtZ8+B1TW88fyyzb0nl+r2nlGVbTZzOyKZ00sxyvWv7rdu75j2uiVm5bmLni9onUgseKyBzK+EeidujmQBQukeKRL31aWI1MHYaKiybKihBSB+6jWZYAhwNASzzV2HLVOGml6QM1EQmqjZnJu+OcoJKm6/T4Ju2qEodm+xQlpEXkDVjh+aKPSA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PHad+S0WPxFLQ3CVfW+TRl5IL6lpHTbb+bjsG5oAIMU=;
 b=GhHAP9bwRb9cIIxlWUlvxgM/2YnYxhXhQU+cRWLP6zPrNUrN6lJG9qXHKXRoWN82CSbWsEErdAvZh5nLUd4bs2ctZCApcQ65ETJawwHW0JW5ru0mjm26v+4PZSEJ7SFEr+TpoYHtwB2B4iKxQGEH91ZU2nLoxpLDQjb5AZDxpUyk3Lb7BvFwluPNPJcDrh8+SUB8E2U1LPqiRCfUbf8pHb1eTGj8wQplLP7bajJ1AR2VoEuxniJqSapdpWW9RKpy0CQwIB93juGCUE60o1BcBYOyzqmCZKDfAXhfLLWzG3nsv9BeU97ipfNjgQRC50O8yxWlr/1djt6RZ/WEo4JgMA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=fb.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PHad+S0WPxFLQ3CVfW+TRl5IL6lpHTbb+bjsG5oAIMU=;
 b=PdqWg621Rzn2G7kjGcUR0tyenjjmVmK5sCNaHSt5WGxv5IkPcUmc44taUsOmnXK5H4Zy4bRy4PR7si3qWc7X1Ak8R6mnLA2M67Uv8iObyy5hc9IRbasygLxFPnSC8bgqNyyg+1RFtntj6MaK48zsYuERwlZ5Iu9EFz1dRXYRc1U=
Received: from PA7P264CA0152.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:36c::11)
 by AS2PR08MB9248.eurprd08.prod.outlook.com (2603:10a6:20b:59c::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 01:51:54 +0000
Received: from MI3PEPF0000848C.eurprd02.prod.outlook.com
 (2603:10a6:102:36c:cafe::8b) by PA7P264CA0152.outlook.office365.com
 (2603:10a6:102:36c::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 01:51:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000848C.mail.protection.outlook.com (10.167.240.139) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 01:51:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AkikgJ1zg6H9MEy4h0VmrOGZVlIpX+HzNh74B79aGEeZ3tenRWS+5XgUapckqahAM9i9Ac/nhOk1F2NowWmG3SEf/+pPEuocyKXEu0cw0SshW5AyieNU7BvWsCbPY+UVQN7RNwu6HWC8WAp6TrI0FfPots7ej7IGCM0BCuNGgZbOKpw5Kcd8iEr2lIa/FGcmZ2Pu+nyeaIdyda/G6FQmLAw3kWJZs/CH4VdxkiAKqpHvdRE9lDl/6RxnPcCD5C1lV3814nt+3RdvvTnvF0G20r9oAv4V9azoJjkl43WiV39GoxeYzg8LPSII4jtzrtk1zZ4wK3cxnxClOfiQHd7z5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PHad+S0WPxFLQ3CVfW+TRl5IL6lpHTbb+bjsG5oAIMU=;
 b=GAmlA51Nz86IIb0l4kBzoNDzDJpdAygk6QTajGRyV+knh6V5xGHK/yV8W8FQAy5gFhuQUhAVQp77h8PqiSwkb2T7AQtjgl4DLIFjrecupq+ZPMX/+TF4BVrgQY8xue6Rn4pG0zP7aBsUXI9yWznNF/VZbgzqJ5nLilM7L34ODz7QJWKbe9QgBcGoSLFyUk0eao7fJxs83MsR9DKxjcj1dNxtsLut1Mq41N1fxORGIc0yC1oiPy52LdF/ke1Jz+pPzen5O9JSKSmB/0Z/31XxwOHdKJOvB+TLxW1SRODhYFr1FSeTXN63hMF1m1TqnMfAuPJ1GPDQcIbWZ5LHO0yrIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PHad+S0WPxFLQ3CVfW+TRl5IL6lpHTbb+bjsG5oAIMU=;
 b=PdqWg621Rzn2G7kjGcUR0tyenjjmVmK5sCNaHSt5WGxv5IkPcUmc44taUsOmnXK5H4Zy4bRy4PR7si3qWc7X1Ak8R6mnLA2M67Uv8iObyy5hc9IRbasygLxFPnSC8bgqNyyg+1RFtntj6MaK48zsYuERwlZ5Iu9EFz1dRXYRc1U=
Received: from PAXPR08MB6478.eurprd08.prod.outlook.com (2603:10a6:102:159::16)
 by AS2PR08MB10205.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 01:51:16 +0000
Received: from PAXPR08MB6478.eurprd08.prod.outlook.com
 ([fe80::c8fa:259b:e024:e40]) by PAXPR08MB6478.eurprd08.prod.outlook.com
 ([fe80::c8fa:259b:e024:e40%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:51:16 +0000
From: Mike Leach <Mike.Leach@arm.com>
To: Amir Ayupov <aaupov@fb.com>, James Clark <james.clark@linaro.org>, Leo Yan
	<Leo.Yan@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, Alexander
 Shishkin <alexander.shishkin@linux.intel.com>
CC: Will Deacon <will@kernel.org>, Mark Rutland <Mark.Rutland@arm.com>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Jonathan Corbet <corbet@lwn.net>,
	Mathieu Poirier <mathieu.poirier@linaro.org>, Randy Dunlap
	<rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, Daniel
 Pereira <danielmaraboo@gmail.com>, "coresight@lists.linaro.org"
	<coresight@lists.linaro.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-perf-users@vger.kernel.org"
	<linux-perf-users@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v6 4/4] coresight: Add pmu_pulse/extout_pulse
Thread-Topic: [PATCH v6 4/4] coresight: Add pmu_pulse/extout_pulse
Thread-Index: AQHdeSEM9bTaT3LqGkWcQHSGmYtTELdSeq7A
Date: Tue, 8 Dec 2026 01:51:16 +0000
Message-ID:
 <PAXPR08MB6478035053F9F5FDE12E8A8C8C562@PAXPR08MB6478.eurprd08.prod.outlook.com>
References: <cover.1795196854.git.aaupov@fb.com>
 <d15e5919ff7c24a6454befcc6ccd2e1928530528.1795196854.git.aaupov@fb.com>
In-Reply-To:
 <d15e5919ff7c24a6454befcc6ccd2e1928530528.1795196854.git.aaupov@fb.com>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	PAXPR08MB6478:EE_|AS2PR08MB10205:EE_|MI3PEPF0000848C:EE_|AS2PR08MB9248:EE_
client-request-id: 4998831f-429e-4922-90ec-23b8debfb071
request-id: 0b989f32-fbd9-41c2-440c-08df54cdbf28
X-MS-Office365-Filtering-Correlation-Id: 67614266-8c4b-4ae3-4c52-08df54cdd3d5
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|10070799003|366016|23010399003|7416014|376014|38070700021|10067099003|261102123227099003|56012099006|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info-Original:
 W1t+vl9+1AS2V+RezU9CxZ16/xGVHKC/sBP//i0Sn7ldNowbi5ZDkEAa78KM7GjfjCADpEeLjJvXeauzuMntMNmeqZYGHdfKCXJSISIndFPNCsNeOycsCOX9Ukf3TNyhN6FZbqmQQuCLABIn49Z3c86qUDqbz78IxmPJZRX7aVcBu1hOCQ8JdF7+eRkHILojpJ/O+xdQidsttN8vlJJaW8rz0zJG3Dy8gLbNkxba51u3+gHf9UJ5aLJmx38xsN2wu9kgn2G9kfKKMObv9mGVcEBKW6jZXIB4PmbKh+qn8y/TLnhDshnPh0peITjOJpRh4nnYsUKGseAGwmKyetXA4MLJaS1b/5PIv9jqc76Dc3kbLPlyeVoCNeYM9I8bzYqgV72PmwSoE1vG41eiVoIOkc9oG9O9iOy7nlG/ztp9riFDv7L7X8IugwaDuQtTCgDa2b9FnDNNj7ytnv8YAhML7avMj07e1gyHP2r9zwfMzpDFw7ZuH6AGlIrHeKVZ4ndEp9NdBeSbS+t9Dy2DqjOGiiB0gfx2hkXWYfQFfstMMp3VQXjzEanOQuCrsEYtVA3XoQqfSS3G2gCqzwvd9vcRxmkFVZ8YBHCg3TZ2dkmIEIe3eN+c89SIivZzzoTPIZB13sBmbLWuYBUV1Hi+dGWxj1seX4AjInMs62ZmLvDWodN2qzZ+KZGqLSYCzeecyUAbhAyDqtGAKcRFVw1K25i45sccxK+uhKQB1w4Gyk0Nm8I=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(366016)(23010399003)(7416014)(376014)(38070700021)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
 llwKyQGoWeJL27qR8o6Hk6lD8XMGUR+hLe/mMXSOUFIrdFByy4KQ3fXQE+K4AZR3DAjtNU78Ju9lVOqHnh21ZE4Q6SWaAsxw5BYWN2oZJj7+2r136Gl23UPjqbej0oWfV663WMP93GRq1FchVhqOWonJ31u3tHKf2tG+K/Q7b4s9vCN0E4IwxAYlEM+r7M7fvVZ3wSheflt2SEh09Hqkpr4n1NP8SHD0JZJlTqkdmFceYk40gSSIfuEy4/BjcmmYUevCGvpb04ZLezI88d4R3Wutc1403z8M8oHy7sDn3f7fTvTfYgiJfTXK5jQ2epbV7/NK3CTNZpL2gY2TmRcexg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB10205
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF0000848C.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	0b989f32-fbd9-41c2-440c-08df54cdbf28
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|35042699022|23010399003|1800799024|36860700016|376014|82310400026|14060799003|10067099003|56012099006|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261021123027099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	vuiZTjVbccW2HanFYuAZMP2XQCxgfT2xgSBbIBmSe+XKRdB/ye5HTg1Sn5VKB3KnlzFKiOcPn+X2FjyogNDkgbyyK6qMae4KQ96sauZioMsaVMHhmYSE9LqVG6Fp/tXwz5/wENcVIJqsvJEZnqW6UW6oRrUzJcgwq9yVmAjJOdeV1DLklKhrOqTENi/wDSF55W+Eg+4EgtNAwdu9jlVkdrRxJKiZfS9+sWxF6KydQLjnjS3a/bFZK9aYIkWV1NikbrFsEMwRZ/X1vdQYVoMlNd3dRelEyR9lVEo99d8eAcvP/V9zQq9CmoRYQXFK/HBjBtoj7ivJE2/5cxGtXz9zUW5dwiRWmnh6XLvpJCtipUyqwcTjNfwnPbXmPjHnI2GXKRZ6UMADG3/kX2cbsQU3ykX7gALjg/mDUkgUlXLCaG3lrQn6KwKDp7UUl0FsX7y1u/xpnQZAiAU3MXstZV3bXdClfedkkWeIPxPRGXXfR6Wd4eiqmWZEHPq3NhJrOiMlcxcQICIEje7Dgrj4c9x0kRhpzWFE2jtJRDftPFSXsDwMN4D/Wb7S3rO5pGvaSiAX5NJG8wLE981nnUNNYpZ1QmV5mvNhzAlsQZwEHWYnn5Ab1/kp0HxBn8xUfs2vA/axx3+mdVdnc5ywzmFlJrNQ6P8lfgrCsgmLsEsocL7xYNvl2zce1A0uLxLWyTt/n4mj+OOJtmywutCmvy3aySn8sg==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(35042699022)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(14060799003)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Q3IaylGNkUEb8vp7P+/ZOyJYkuM2EgC5fMHDn+3ehJib68/AJbcZWFZKYhQXBN0nay5oyRc8DvBdm4ZDsmN6OaehRyEu06xvov0KE1rzxMHGtr/R0UbQg3d8T7MkrtfCYL7T5MFbDQc5HwJVgkL83b+ZZGThzTrf2E7Ez3qcmIxhrS6P2B81SNOltHSlZ9JYYQT/J1tmAfAAlb6dBkSyI6TYWX1sJbq2VRwrwbNGnOzVMHI2jDp3YV0/x/U5GvOTFIP3VgR9e/gXhi+Z53us1JJR5QiQ0yTkIBJIF1Dbh+jvR7bqNBX7q31dnZaQjNAcrJPkvfZkcqArhvMQ5bWj+Vnk4oMDMMC23C75H2dFVTcqkDwOtNGzIogXFgQRfIRp3zOemYnImOPoiIOThv5BRPy9G/lH7DKzVr2RJOX0j0PEorXhB4QBfx1HdKIyzuQG
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:51:50.6913
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 67614266-8c4b-4ae3-4c52-08df54cdd3d5
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000848C.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9248



> -----Original Message-----
> From: Amir Ayupov <aaupov@fb.com>
> Sent: Friday, November 20, 2026 6:55 PM
> To: James Clark <james.clark@linaro.org>; Leo Yan <Leo.Yan@arm.com>;
> Suzuki Poulose <Suzuki.Poulose@arm.com>; Mike Leach
> <Mike.Leach@arm.com>; Alexander Shishkin
> <alexander.shishkin@linux.intel.com>
> Cc: Will Deacon <will@kernel.org>; Mark Rutland <Mark.Rutland@arm.com>;
> Greg Kroah-Hartman <gregkh@linuxfoundation.org>; Jonathan Corbet
> <corbet@lwn.net>; Mathieu Poirier <mathieu.poirier@linaro.org>; Randy
> Dunlap <rdunlap@infradead.org>; Shuah Khan <skhan@linuxfoundation.org>;
> Daniel Pereira <danielmaraboo@gmail.com>; coresight@lists.linaro.org; lin=
ux-
> arm-kernel@lists.infradead.org; linux-perf-users@vger.kernel.org; linux-
> doc@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH v6 4/4] coresight: Add pmu_pulse/extout_pulse
>=20
> Drive external output 1 from the always-true trace resource for an
> external consumer to count. Change only EVENT1 so other event fields
> remain intact, and avoid output 0 because it is the trace trigger and
> can stop TRBE capture.
>=20
> Producer resource validation loads the feature only on trace units
> implementing EVENT1. PMU counting support and implementation-defined
> output routing remain independent consumer responsibilities. Include
> the preload declarations in the defining translation unit and document
> setup-time source filtering and the separately selected trcextout1 event.
>=20
> Assisted-by: Devmate:GPT-6.1-Sol
> Signed-off-by: Amir Ayupov <aaupov@fb.com>
> ---
>  .../trace/coresight/coresight-config.rst      |  6 +++
>  .../trace/coresight/coresight-perf.rst        | 15 +++++++
>  drivers/hwtracing/coresight/Makefile          |  3 +-
>  .../coresight/coresight-cfg-pmu-pulse.c       | 39 +++++++++++++++++++
>  .../coresight/coresight-cfg-preload.c         |  2 +
>  .../coresight/coresight-cfg-preload.h         |  2 +
>  6 files changed, 66 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/hwtracing/coresight/coresight-cfg-pmu-pulse.c
>=20
> diff --git a/Documentation/trace/coresight/coresight-config.rst
> b/Documentation/trace/coresight/coresight-config.rst
> index 6d5ffa6f73471b..1c194fd5f55816 100644
> --- a/Documentation/trace/coresight/coresight-config.rst
> +++ b/Documentation/trace/coresight/coresight-config.rst
> @@ -42,6 +42,12 @@ accesses in the driver - the resource usage and
> parameter descriptions
>  translated into appropriate register accesses. This interpretation makes=
 it easy
>  and efficient for the feature to be programmed onto the device when
> required.
>=20
> +The device driver checks requested event fields when loading a feature. =
For
> +example, ``extout_pulse`` is loaded only where EVENT1 is implemented,
> based on
> +the trace unit's decoded event count. A valid feature requiring unavaila=
ble
> +resources is skipped for that device. This does not check whether a PMU =
can
> +count the output.
> +
>  The feature will not be active on the device until the feature is enable=
d, and
>  the device itself is enabled. When the device is enabled then enabled fe=
atures
>  will be programmed into the device hardware.
> diff --git a/Documentation/trace/coresight/coresight-perf.rst
> b/Documentation/trace/coresight/coresight-perf.rst
> index 0a77741a431ef9..dbae2acd3634a9 100644
> --- a/Documentation/trace/coresight/coresight-perf.rst
> +++ b/Documentation/trace/coresight/coresight-perf.rst
> @@ -109,6 +109,21 @@ Example for triggering AUX pause and resume with
> PMU event::
>          -e cycles/aux-action=3Dpause,period=3D10000000/ \
>          -e cycles/aux-action=3Dresume,period=3D1050000/ -- sleep 1
>=20
> +Using external-output pulses
> +----------------------------
> +
> +The ``pmu_pulse`` configuration drives fixed external output 1. Separate=
ly
> +select the matching PMU event, ``trcextout1``, to count it. The hardware
> must
> +support and connect this output to that PMU; this is not checked
> automatically.
> +
> +Perf skips CPUs whose trace units do not support this configuration and =
fails
> +setup if none remain. Use the PMU instance that counts output 1 on your
> system::
> +
> +  perf record -a -e '{cs_etm/pmu_pulse,aux-action=3Dstart-
> paused/u,cycles/aux-
> action=3Dresume,period=3D10000000/u,armv8_pmuv3_0/trcextout1,aux-
> action=3Dpause,period=3D5000/u}' -- sleep 1
> +
> +Tracing starts paused. The cycles event resumes it every 10000000 cycles=
;
> +``trcextout1`` pauses it after 5000 counted pulses.
> +
>  Perf test - Verify kernel and userspace perf CoreSight work
>  -----------------------------------------------------------
>=20
> diff --git a/drivers/hwtracing/coresight/Makefile
> b/drivers/hwtracing/coresight/Makefile
> index ab16d06783a572..e2768c79d08616 100644
> --- a/drivers/hwtracing/coresight/Makefile
> +++ b/drivers/hwtracing/coresight/Makefile
> @@ -28,7 +28,8 @@ obj-$(CONFIG_CORESIGHT) +=3D coresight.o
>  coresight-y :=3D coresight-core.o  coresight-etm-perf.o coresight-platfo=
rm.o \
>  		coresight-sysfs.o coresight-syscfg.o coresight-config.o \
>  		coresight-cfg-preload.o coresight-cfg-afdo.o coresight-cfg-
> pstop.o \
> -		coresight-syscfg-configfs.o coresight-trace-id.o
> +		coresight-syscfg-configfs.o coresight-trace-id.o \
> +		coresight-cfg-pmu-pulse.o
>  obj-$(CONFIG_CORESIGHT_LINK_AND_SINK_TMC) +=3D coresight-tmc.o
>  coresight-tmc-y :=3D coresight-tmc-core.o coresight-tmc-etf.o \
>  		      coresight-tmc-etr.o
> diff --git a/drivers/hwtracing/coresight/coresight-cfg-pmu-pulse.c
> b/drivers/hwtracing/coresight/coresight-cfg-pmu-pulse.c
> new file mode 100644
> index 00000000000000..139596d54d5883
> --- /dev/null
> +++ b/drivers/hwtracing/coresight/coresight-cfg-pmu-pulse.c
> @@ -0,0 +1,39 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/* Pulse trace-unit external output 1 with the always-true resource. */
> +
> +#include "coresight-config.h"
> +
> +#if IS_ENABLED(CONFIG_CORESIGHT_SOURCE_ETM4X)
> +#include "coresight-etm4x-cfg.h"
> +#include "coresight-cfg-preload.h"
> +
> +/* Output 0 is the trace trigger and can stop TRBE capture. */
> +static struct cscfg_regval_desc extout_pulse_regs[] =3D {
> +	{
> +		.type =3D CS_CFG_REG_TYPE_STD |
> CS_CFG_REG_TYPE_VAL_MASK,
> +		.offset =3D TRCEVENTCTL0R,
> +		.val32 =3D ETM4_RES_SEL_TRUE << 8,
> +		.mask32 =3D GENMASK_U32(15, 8),
> +	},
> +};
> +
> +struct cscfg_feature_desc extout_pulse_etm4x =3D {
> +	.name =3D "extout_pulse",
> +	.description =3D "Pulse external output 1 with the always-true
> resource.\n",
> +	.match_flags =3D CS_CFG_MATCH_CLASS_SRC_ETM4,
> +	.nr_regs =3D ARRAY_SIZE(extout_pulse_regs),
> +	.regs_desc =3D extout_pulse_regs,
> +};
> +
> +static const char *pmu_pulse_ref_names[] =3D {
> +	"extout_pulse",
> +};
> +
> +struct cscfg_config_desc pmu_pulse_etm4x =3D {
> +	.name =3D "pmu_pulse",
> +	.description =3D "Pulse external output 1 for an external consumer.\n",
> +	.nr_feat_refs =3D ARRAY_SIZE(pmu_pulse_ref_names),
> +	.feat_ref_names =3D pmu_pulse_ref_names,
> +};
> +
> +#endif
> diff --git a/drivers/hwtracing/coresight/coresight-cfg-preload.c
> b/drivers/hwtracing/coresight/coresight-cfg-preload.c
> index 4980e68483c5b9..a9a60a1c408455 100644
> --- a/drivers/hwtracing/coresight/coresight-cfg-preload.c
> +++ b/drivers/hwtracing/coresight/coresight-cfg-preload.c
> @@ -14,6 +14,7 @@ static struct cscfg_feature_desc *preload_feats[] =3D {
>  #if IS_ENABLED(CONFIG_CORESIGHT_SOURCE_ETM4X)
>  	&strobe_etm4x,
>  	&gen_etrig_etm4x,
> +	&extout_pulse_etm4x,
>  #endif
>  	NULL
>  };
> @@ -22,6 +23,7 @@ static struct cscfg_config_desc *preload_cfgs[] =3D {
>  #if IS_ENABLED(CONFIG_CORESIGHT_SOURCE_ETM4X)
>  	&afdo_etm4x,
>  	&pstop_etm4x,
> +	&pmu_pulse_etm4x,
>  #endif
>  	NULL
>  };
> diff --git a/drivers/hwtracing/coresight/coresight-cfg-preload.h
> b/drivers/hwtracing/coresight/coresight-cfg-preload.h
> index 291ba530a6a520..0058627f65ae5b 100644
> --- a/drivers/hwtracing/coresight/coresight-cfg-preload.h
> +++ b/drivers/hwtracing/coresight/coresight-cfg-preload.h
> @@ -12,4 +12,6 @@ extern struct cscfg_feature_desc strobe_etm4x;
>  extern struct cscfg_config_desc afdo_etm4x;
>  extern struct cscfg_feature_desc gen_etrig_etm4x;
>  extern struct cscfg_config_desc pstop_etm4x;
> +extern struct cscfg_feature_desc extout_pulse_etm4x;
> +extern struct cscfg_config_desc pmu_pulse_etm4x;
>  #endif
> --
> 2.52.1

Reviewed-by: Mike Leach <mike.leach@arm.com>
