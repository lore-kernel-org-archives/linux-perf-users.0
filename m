Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.69.41
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796694719;
	b=QhT3VfGUi3HmU6542VCQrFRC+aFhd3UmZt1ieyfjin2M20S/W2JBQmVndfbUITEaK+ko
	 Cs5zeQAE9MEWRvGe8A07q54FmupMtqOElKFa5MRoBVHxfu+ZWsqJmU7kiiiqPQd6L71q7
	 FT+6Err3Ht544p8c8fjvNrAS46lgc7NLneG2YR3jt5xCfZzEtijbPtzQ6kZvKd10Z9+mm
	 kapHKhWeVWvvJRPz93Nq/DBX6sIF+pHcdzr72pI6nAL/mOqR3tb5EFtQl+2m/Sq77PwCs
	 8VxJSmFrN+icTRnVHw8u+Ukv8dQ/ogAMTRwReeMc4xfKoHN88q+rN+rWE46aqpXlbCA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694719;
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
	bh=qA0r6UeTiSQH0ypdZ/Sew4W+h6bh9oFxnANLqT284+k=;
	b=w588z4mOMcFvIBOJCxzfxcVcDZFRXk5iHutSxTMnXPAqxnbyIJAH2AoJ++OP8RCDyNhG
	 pDuIAIsUBbHGnOn80QGwTQk6ueQt/lMfS9DXmuuB6tHSffKLdVIa8S/q3QrxyOFv/HVz4
	 AZ+07UggrKrxCSj/5dmqqznnrSU8+26j9D+Vlcgb7HzbqFGNXBSmjuvhXzlSGnHjGdv53
	 a3sxm989POD5a/9MNUfQMoiTnUTApxAd44r27WyHI0MS6gNdMAP1VVnKGi/VaV7n4r8Mx
	 5N9OoSrbCewo5zj+GnpbWEgGXgR9eApGLV/B7tv8CU50YxeVyfKsVgL2mWAWrYbI7uQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ckrzD5yx;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ckrzD5yx;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.69.41
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010041.outbound.protection.outlook.com [52.101.69.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC0E606A336;
	Tue,  8 Dec 2026 01:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC0E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ckrzD5yx;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ckrzD5yx
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=weYa4Feg2NpexUQQWT4oqV25VXPJr/1ZMN3JHPFYOlIS5L+274CVIDS34LD4K1rVZ+oiAlq8z59ZUxM5EUiCkBO4FTQemLYZF/dy03Su2Y2/LMmtRDzSztlCmpgck3gpVwMoTZJf9n3gY2G26gdubDmpLFraQtYKh68LDR0Tif5on7n5SsPIUQz5Prmh5ruNMqmFw6pXI6FB46GGpclwNrcGBqBG5zFEmRYr2LFLYgqsM9bmXnuhhsSEt3hz/VLUPu76+0R9gMGdbH4Jp6Stz21L9HFSsc7JXSQVQ1Am2qAhOdt5K1vT2w3I7lhBlN3Oab0icf1xZbTWX0bRwYvcHQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qA0r6UeTiSQH0ypdZ/Sew4W+h6bh9oFxnANLqT284+k=;
 b=OmVm+VnPNRctWHd8IkFQ+fKMAosu47gMS+s+H6TG6UFBFoYCi+TV6JPfUrNtXg11FipQTMpJHKNHyPGcgM+9pVE/Kb5M++lHkQa8RZ1dpOaHurycwGpiSMFUZGg/2uHuJEyy5muPXBUIztF5vhJcpyAG17rBbzPcHGZEV/CPVTucpn2V11plSDorLo+5hvMVk3TjMqgsmeSft7zyXbRa43SJBwTCq0pl/DMU/JruYjdc4IFu9QwwXUGj8qTBxfyWfQHtE+cm+Ife+BSCVJ18I6BpH32ua+daXUuKeslWUENuQYH9SfLvb9H8QOINV7XiXuq5PMDXe1CtEQCCWv0tqg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=fb.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qA0r6UeTiSQH0ypdZ/Sew4W+h6bh9oFxnANLqT284+k=;
 b=ckrzD5yxDOzQVQFFQGXyqUhBcgSE+DCPfwdDhi96naLdQUDMFgrDRU8EaMhDRBF4kL1fJwbbdnPgm9xi8TYw5eSOsiojIDaoKohYmGhpxqyMKyYP7kkOFwYf234EH/7iwe3lMXb96nbH1a//kFJTcOF/V1OKTSJ645rPQaN78r4=
Received: from OS6P279CA0145.NORP279.PROD.OUTLOOK.COM (2603:10a6:e10:3a::19)
 by DB8PR08MB5369.eurprd08.prod.outlook.com (2603:10a6:10:11c::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 01:51:54 +0000
Received: from CPH1EPF0000052F.eurprd05.prod.outlook.com
 (2603:10a6:e10:3a:cafe::16) by OS6P279CA0145.outlook.office365.com
 (2603:10a6:e10:3a::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 01:51:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF0000052F.mail.protection.outlook.com (10.167.241.170) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 01:51:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R1zCnpyilq9eZwZtl7Vc0g9azT9JCvNVnEub7xMagP4QG3r3rcGMeKnQ9CASe01h/+57LrOxDZhEnFigfkp2SvsYugf0OIqq94Ke1eOB6e9b9HzaqNY9Hc2NHmEK7RMkdBrUua/0jb+WaWkwWsfb/W4eMPA0J1yHnsBlC24w07STBQoXM75/5Clgof9bnnC7E1VxqmPUUhedOF48csJXgj+eutBuFnlSwMqMmVJ2ey3tlBLCPADRFEbExVsg+XyQvhTnCeC2Dh7utM5TaUK1sBReinPZNh1F01cGshuBQKrw+BQsAVpOKSGXLas5xUtmIX+ultUFT32t/GeRtobMsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qA0r6UeTiSQH0ypdZ/Sew4W+h6bh9oFxnANLqT284+k=;
 b=VMYDhZwrjVfcpCcTRPuco8ehopEFHtAIJqP3HNbF5ZmBU578h0zb1Y0SZfeYthw2j/Mad01RZhVlKoIgTZt5v0cIf+G7yvH8+0TFq4LcCxufxpoFitJrXOCdl+utbHvJ56mZfXFAsTk50IDxHAFRkH3OBuu+AVSl1e89jH83P2cvfA+7UWecZ0IH2XbC0Olg1YIJNtll96xnL3XUXSiYVI0A6YoRcrYT+lD/VYQunNN588TVhclvm215CWCfHkKr/nSknlcsjMoSMxWV5Zf3I4GF0p8+H85/GsAeefMHdXFkn3ZUcK8ULYu5oVwQfMVDSmgF/lWe2RyEDyO87KrMXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qA0r6UeTiSQH0ypdZ/Sew4W+h6bh9oFxnANLqT284+k=;
 b=ckrzD5yxDOzQVQFFQGXyqUhBcgSE+DCPfwdDhi96naLdQUDMFgrDRU8EaMhDRBF4kL1fJwbbdnPgm9xi8TYw5eSOsiojIDaoKohYmGhpxqyMKyYP7kkOFwYf234EH/7iwe3lMXb96nbH1a//kFJTcOF/V1OKTSJ645rPQaN78r4=
Received: from PAXPR08MB6478.eurprd08.prod.outlook.com (2603:10a6:102:159::16)
 by DU4PR08MB11272.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 01:51:19 +0000
Received: from PAXPR08MB6478.eurprd08.prod.outlook.com
 ([fe80::c8fa:259b:e024:e40]) by PAXPR08MB6478.eurprd08.prod.outlook.com
 ([fe80::c8fa:259b:e024:e40%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:51:19 +0000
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
Subject: RE: [PATCH v6 3/4] coresight: perf: Filter sources lacking the
 selected configuration
Thread-Topic: [PATCH v6 3/4] coresight: perf: Filter sources lacking the
 selected configuration
Thread-Index: AQHdeSENrSRcoV9QxUCycf4rMcUIWbdSelxg
Date: Tue, 8 Dec 2026 01:51:18 +0000
Message-ID:
 <PAXPR08MB64785F011D9AB5E4940B61958C562@PAXPR08MB6478.eurprd08.prod.outlook.com>
References: <cover.1795196854.git.aaupov@fb.com>
 <7ba910406fc81e09d31e9c6f3909012b9b85bf22.1795196854.git.aaupov@fb.com>
In-Reply-To:
 <7ba910406fc81e09d31e9c6f3909012b9b85bf22.1795196854.git.aaupov@fb.com>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	PAXPR08MB6478:EE_|DU4PR08MB11272:EE_|CPH1EPF0000052F:EE_|DB8PR08MB5369:EE_
client-request-id: 6fa2f530-e3c7-4b0d-a244-5bdaf4d6ffab
request-id: 05bc3965-f6a7-4f3f-5cf6-08df54cdc0ce
X-MS-Office365-Filtering-Correlation-Id: e1fb8864-8a77-4391-8be4-08df54cdd540
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|10070799003|7416014|376014|366016|23010399003|1800799024|38070700021|10067099003|56012099006|261102123227099003|261021121427099003|261102130727099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info-Original:
 leqgs0IplVdLG27A4XlZZ+M2QxTBG6ct/KnDhscIzguiZQ+vsRTqycZTmmWb3Wz8x7vsiTHCYrLNvxjztPaJYRG/0+i+bIKR3xqUOEnudZEbStD7XAcTQFdRzbrvst7iL+3qGj7Px1jJ8GMObRRzzdYucDyDucbTPhkMZJXMlmvEQsC2vxdU9q3MPyJRVBvI+ezXNBmoLuX2DrOn0T9hcwJoL850nO0xP9oKhrMRikXMyt7bfCuwuybmdIadJTjf7BybgXP+EVNwE76zbUExhrHI88e6DwgylxOQsC1cRA+OUvGRLpYbrd8PRExtCfDdCwCbaujEDjSphy0nEfOfE9soD4eo9Kej61rAqCaW4+W4IgWCBI67mYGPgJfWtl//UxpxmUi2zXA/cyuxuej88GT+K3cu2c02zRK6zAdpyGl0PUorLK9SnLN/Jk4qmX3ht/HCQHt6NByFDi4O8513Jx/LY352dSAthVubVu9EeT9PzP+Y4RO9Ysp4SgmUF6m8lH7+c55yoahfchWMXPL/SJcFGcpX/lbsvn4SPx1P62sHpcEhZNfVT1o+X4e6gFMtxJgGA0QN5AnY7DUJ1gR5l2XiDxtilx2dWXfZcwMEseQu1PBXFdiOu+JLTkF5vIPBHGnwrwZVhTQOebDwHFNcOcym0khUIJkF78BNbNwov6vQb3mzYGZOIRGfWG0IsJYGkFp4W34b3ZU9gyu16u0PoIMCLX46RSTxUPOxDNP5wu4=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(376014)(366016)(23010399003)(1800799024)(38070700021)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261102130727099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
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
 CE73448msMpMJpHWE16NbI2xDiusH+4urrUVbjFJOe/wOAEFDc6jJIYFIIP83ztRytckzEerNGqfjCR0vUfVtoFCTY4GRaG7sgTz0+2C/4jSJP/BdomenuPOuwCQq/pDa+Wh0y8qLRn7jPluRltfTNeZBOgLVsGqFjKaU/1kUllgASJ83CM62L+8iWkMk36LtFXbhNnoShq61eWXCyu/q7B0RQqRZGfW6yrJP4vID1RbeGLZ18xtFoauMmcuXitTgTgn0l88mgqMxLWd3Nas0E57kaAns9flbIFPzLp+vzYI2TuQ7hWJTrpCtv4GHfxdmvwj6NMZZG2PrQL5XP9KvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR08MB11272
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 CPH1EPF0000052F.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	05bc3965-f6a7-4f3f-5cf6-08df54cdc0ce
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|14060799003|82310400026|7416014|36860700016|35042699022|23010399003|11063799006|4143699003|6133799003|22082099003|18002099003|261022075727099003|56012099006|261102130727099003|261028144727099003|261102123227099003|10067099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	NiNsmr+fQP8PwCWzXv6C5lVZmrwAMarZDECtosnE2PexeQM3zFfn+MUGfGT6MVZx1TOXgSol6GCod2ng2odfD92gTDgQPOzwTxgu8twcHZM/KyMXE7IOM5G6/w4piCtAiFzPOGvtrTzXj8hDumXUTqzaMmR9Sdll38ZADcmg+voMCh8uMs08a6QD5HlOAOYbh3FYAuzkNKcUnF/iYrNXk5l7nb0QtOqetrcRsHYnVuZ5h4eLuFcuC5QQ1XWK0p2e5M75ylj8BEBjJB+ZHk+MbyAH21rBs9akPo8yohQG4T+ojrN7aS5X2snrV/7eXHdUSyiXGrz/lexuT9F7pv8ObGz/nI8qiiqv7uMOStNtecoFEux9rVCrLTVjmyHUO+thQDZdZCqCRP0KHcGVRIc8nkYWNyA9A91jHfzLAi8eoMkF/Xy7eQ/VQ5csiitHLXTRAi5bBiOY/DT6eSNPo/Y9TnX200NoXDjG3W4KJlMPMJKRu1tD9WsahuufdxkipbpR4CI+gbWJ9rAwriM/3BZN7+ipkSONjVXg/afUTjhWlKVAlyCIEwKnEUhQ8eSB0yoo0tWQQ4entGHfrZaPnOXbrYmy6H2bc/57Pme0gBAv4K5TXVGTjac5svxmWVJIjbp1U+QuFqzeW99QzR+YBm3GnS/AtMNtldELu0bAZDZ7YFjT170EGHBo1XeyoxLurNNTwv85w3LLJFSWgeQBF05KtQ==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(14060799003)(82310400026)(7416014)(36860700016)(35042699022)(23010399003)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(261022075727099003)(56012099006)(261102130727099003)(261028144727099003)(261102123227099003)(10067099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4oGb2hE5WQzCU5PLN6q2sDOGzjJyB+RlmiSiFytkIDLDCu4RgefD8ZN2jY+BjE1EMoD7fYWUsjKn8z+apVZpuxNoSTkk8/NQ8XEgJQyR/Wyl6AN0lNBvQfb3fMsQvi0t8+8CLfAhDZsSGVLTi7xK7dZ79HqGrKqKQ/hD1w5s1ix1Pa9vpzKoFwNVInBsowrTQek8qvMsIqEFfBdahQpjx8Y8fbz7WJwnJ0ZxJ57V0z86HvcDqObKfd1ISEEHePlDEJK9fxautGIZ3tYZIagN897/UmOyaoMmKzjQV7rRMgZFcuKNHtM+06sAU2alrwE7v3weQMmHx0lwm8uP0/iLl3Z7VEUppX7LFQeUwZVGxMS3Z+ZRzlz1Zgu5H1y0d5yBHRXJYg86L0ZYWgXpxL/matAe2IzyTjD5SH9T/2a8aRf7b9FspzWA074XIOeqXqNm
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:51:53.0762
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e1fb8864-8a77-4391-8be4-08df54cdd540
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000052F.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR08MB5369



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
> Subject: [PATCH v6 3/4] coresight: perf: Filter sources lacking the selec=
ted
> configuration
>=20
> A system configuration may deliberately omit some CoreSight devices.
> Keep generic configuration enablement as a successful no-op for
> nonparticipants, but exclude ETM sources without the selected
> configuration before allocating an AUX session.
>=20
> Add a setup-only query while the configuration is globally activated,
> checking device registration and per-device availability under the
> manager mutex. Use the existing path-building failure handling to remove
> unsupported CPUs and fail setup if no usable source remains.
>=20
> Suggested-by: Mike Leach <mike.leach@arm.com>
> Assisted-by: Devmate:GPT-6.1-Sol
> Signed-off-by: Amir Ayupov <aaupov@fb.com>
> ---
>  .../hwtracing/coresight/coresight-etm-perf.c  |  4 +++
>  .../hwtracing/coresight/coresight-syscfg.c    | 32 +++++++++++++++++++
>  .../hwtracing/coresight/coresight-syscfg.h    |  2 ++
>  3 files changed, 38 insertions(+)
>=20
> diff --git a/drivers/hwtracing/coresight/coresight-etm-perf.c
> b/drivers/hwtracing/coresight/coresight-etm-perf.c
> index 09b21a711a8764..2d64c3314c0bad 100644
> --- a/drivers/hwtracing/coresight/coresight-etm-perf.c
> +++ b/drivers/hwtracing/coresight/coresight-etm-perf.c
> @@ -350,6 +350,7 @@ etm_event_build_path(struct perf_event *event, int
> cpu,
>  {
>  	struct coresight_path *path =3D NULL;
>  	struct coresight_device *source, *sink;
> +	u32 cfg_hash =3D ATTR_CFG_GET_FLD(&event->attr, configid);
>  	int ret;
>=20
>  	source =3D coresight_get_percpu_source_ref(cpu);
> @@ -361,6 +362,9 @@ etm_event_build_path(struct perf_event *event, int
> cpu,
>  	if (!source)
>  		return NULL;
>=20
> +	if (cfg_hash && !cscfg_csdev_can_activate_config(source, cfg_hash))
> +		goto out;
> +
>  	/*
>  	 * If AUX pause feature is enabled but the ETM driver does not
>  	 * support the operations, skip for this source.
> diff --git a/drivers/hwtracing/coresight/coresight-syscfg.c
> b/drivers/hwtracing/coresight/coresight-syscfg.c
> index 11946e5718fc5e..f4e122f66e98c8 100644
> --- a/drivers/hwtracing/coresight/coresight-syscfg.c
> +++ b/drivers/hwtracing/coresight/coresight-syscfg.c
> @@ -1050,6 +1050,38 @@ void cscfg_deactivate_config(unsigned long
> cfg_hash)
>  }
>  EXPORT_SYMBOL_GPL(cscfg_deactivate_config);
>=20
> +/**
> + * cscfg_csdev_can_activate_config - Check whether a configuration is lo=
aded
> on a device.
> + * @csdev: CoreSight device to check.
> + * @cfg_hash: Selector for the configuration.
> + *
> + * Does not activate or program the configuration. May sleep. The caller=
 must
> + * keep the configuration activated while using the result to prevent
> unloading.
> + */
> +bool cscfg_csdev_can_activate_config(struct coresight_device *csdev,
> +				     unsigned long cfg_hash)
> +{
> +	struct cscfg_registered_csdev *csdev_item;
> +	struct cscfg_config_csdev *config_csdev;
> +
> +	guard(mutex)(&cscfg_mutex);
> +	if (!cscfg_mgr)
> +		return false;
> +
> +	/* Unregistered devices do not have initialized configuration lists. */
> +	list_for_each_entry(csdev_item, &cscfg_mgr->csdev_desc_list, item) {
> +		if (csdev_item->csdev !=3D csdev)
> +			continue;
> +		list_for_each_entry(config_csdev, &csdev->config_csdev_list,
> node) {
> +			if ((unsigned long)config_csdev->config_desc-
> >event_ea->var =3D=3D cfg_hash)
> +				return config_csdev->config_desc->available;
> +		}
> +		break;
> +	}
> +	return false;
> +}
> +EXPORT_SYMBOL_GPL(cscfg_csdev_can_activate_config);
> +
>  /**
>   * cscfg_csdev_enable_active_config - Enable matching active configurati=
on
> for device.
>   *
> diff --git a/drivers/hwtracing/coresight/coresight-syscfg.h
> b/drivers/hwtracing/coresight/coresight-syscfg.h
> index 658e93c3705f1c..05289060a277e5 100644
> --- a/drivers/hwtracing/coresight/coresight-syscfg.h
> +++ b/drivers/hwtracing/coresight/coresight-syscfg.h
> @@ -120,6 +120,8 @@ int cscfg_register_csdev(struct coresight_device
> *csdev, u32 match_flags,
>  void cscfg_unregister_csdev(struct coresight_device *csdev);
>  int cscfg_activate_config(unsigned long cfg_hash);
>  void cscfg_deactivate_config(unsigned long cfg_hash);
> +bool cscfg_csdev_can_activate_config(struct coresight_device *csdev,
> +				     unsigned long cfg_hash);
>  void cscfg_csdev_reset_feats(struct coresight_device *csdev);
>  int cscfg_csdev_enable_active_config(struct coresight_device *csdev,
>  				     unsigned long cfg_hash, int preset);
> --
> 2.52.1

Reviewed-by: Mike Leach <mike.leach@arm.com>
