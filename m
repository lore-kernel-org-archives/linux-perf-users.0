Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797088849;
	b=Sy+dwViGhrfNcWX3GEZ3gzYcx17ze6ApV80mJ5Ay+CapSzUVtDta+7MaT3gBKCXYyciR
	 7Q+IIwFedt2daDt6ujw5idt2BnczpoTotNlumsyARhTpMGMxE4E39EgUCH+xfbwBOOp8q
	 wiIhCjUaVW/MyRN021yWhvZrGW7WzhKcMuKfXnX2z3OMJUs1miAqlY4sA7mEsNz5c6qsX
	 WwvlOYyPCNVW9VfxR9dMkfVhlL4kZlFVymajujrGLlDl02XAy6QzXu/6sVYJQujqyeNW+
	 G0HRRzExKFYb1HtJiwOyRdkCiO+kkJSJZxWcZpuW05TrvWvFQEwaG1mRq3tdifxouwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088849;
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
	bh=LAH9yqQO/Ydzgv7QRd/9kXHjAW4zXq9+UL7GYoEl8pU=;
	b=p+yZDnQxnZ/eWd/+tffPZAZjdlaStzyAD4gAbioaSsRuuQimZ8rNaeUZzbgbsZzAjWdf
	 AYy8uMYXcnUe18i+qZCx62kkCDLkzGjY/QXB8hlMztVsTSQfIoMMkkNzPU0APl9kHP5SW
	 pwY7ria9hx7LGTUOqquYucPvcfdApi1fp7sIZu5m18cotCaJhDZI1dBkYCcIeJQC2GG5Y
	 mRUHvoBz7VcWMQys751zS/E0DLX1MIYmJvazxgPfay1qNuCOkv5/KgC9QzIQmlS65oHH6
	 ipJG42fJilTG4cQS0Ci535MaUS7nlv1+PVYaRL+n579yusgE92c+fuKlsmIO898oI3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W3zE1J9i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.19
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010019.outbound.protection.outlook.com [40.93.198.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E219606A31A;
	Sat, 12 Dec 2026 15:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E219606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W3zE1J9i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KM2YXTL3uXS5x/MraJPt92sBIOTzd93+ukwJGENvfL09FploDIZHn78cTAspuSioNWaDRNP7/Zf4MKx1N3ypMsqVCJTS3x5OMiKVh0XqMQN9+SjEBU1B46XWLTlZsJ5f3iTsM6E8RRp20cmJzymgZR9+eBZspk+cNuGxfVY4k3gLMRMpCRCKRU5dGj1dFicasq0VdrhwXvcH3fW9zVaGWbu2zXayN9UI32e84rVzbB3I1OJrJToN2OQL00SxXUtDC6rIS1qGkuwqP8WB6ahDHOZJ0+xYLak7USV10rasspDaJ5BKu2bliDbn+LEaLyxZqmHelWyE2sw0FgoVKJarXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LAH9yqQO/Ydzgv7QRd/9kXHjAW4zXq9+UL7GYoEl8pU=;
 b=rgP/ke+sFc8ZVHsJ0XtvJgwvyURPTVmXh+p9ck/lWwgBQ3nmTIWrQRokiPyhp2St3AAhGglb6ru38s9aL3aK3jtjV14AiuTZ1XnGX+UwKM6aShev54N3JmKpqRH/MJJGokPJYil1K6mWQbEHkPB/Da3AXjDCaQVoZ9NtSGsS02DiXXcdleED1obX5fg3ltkifY1t2mRlyxGcYtovdEn5si5KkCajbwMXd4OqA2dRYotULh+T40KoR8jyDQR8JdjcRS8iJ760X+/uJ9bAboNuMLHcbCzE2SIDtACWpqgYXkiuzKI9Zb5Zbyx/HHQXeOXmnkK8fF7BNA7DjY3A/TYvig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LAH9yqQO/Ydzgv7QRd/9kXHjAW4zXq9+UL7GYoEl8pU=;
 b=W3zE1J9ihcIzsX+/PvV0IlXfPxkdzCt4d3PtFV3y2Y3wAV+34KlaWhEz/WudS1jKJE0xm/3heniy+41ot60yIaBWwRqDQmOeLFzCod9VkjuiEnweTFRKheZz9O2/z3NYHzm7lqgluQfkrIlF1iT1QKmCvUagEitYAiOviShSRXnzCkfi7bWaVvVHcUOOh1U4vEGjM8iTDf0FVVYIEtowfuAk0mhEy58YjViIUwYEN8xSR6xAJCR/mJ/4xMD7YlKAMRrCNnZzd/pgeczkE/rrIYMHzuCZPgHsLPYvr+vbPbJYzYToGOMQ2eYSJKPVrx+XV1bErlxD/YOjunaU6zB6rA==
Received: from SA1PR12MB6773.namprd12.prod.outlook.com (2603:10b6:806:258::16)
 by SJ0PR12MB5636.namprd12.prod.outlook.com (2603:10b6:a03:42b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 15:20:44 +0000
Received: from SA1PR12MB6773.namprd12.prod.outlook.com
 ([fe80::ba62:69e8:261f:1cdf]) by SA1PR12MB6773.namprd12.prod.outlook.com
 ([fe80::ba62:69e8:261f:1cdf%5]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 15:20:44 +0000
From: Besar Wicaksono <bwicaksono@nvidia.com>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, "tshah@linux.ibm.com"
	<tshah@linux.ibm.com>
CC: "acme@kernel.org" <acme@kernel.org>, "namhyung@kernel.org"
	<namhyung@kernel.org>, "will@kernel.org" <will@kernel.org>,
	"john.garry@linux.dev" <john.garry@linux.dev>, "james.clark@linaro.org"
	<james.clark@linaro.org>, "mike.leach@arm.com" <mike.leach@arm.com>,
	"leo.yan@linux.dev" <leo.yan@linux.dev>, "peterz@infradead.org"
	<peterz@infradead.org>, "mingo@redhat.com" <mingo@redhat.com>,
	"mark.rutland@arm.com" <mark.rutland@arm.com>,
	"alexander.shishkin@linux.intel.com" <alexander.shishkin@linux.intel.com>,
	"jolsa@kernel.org" <jolsa@kernel.org>, "irogers@google.com"
	<irogers@google.com>, "adrian.hunter@intel.com" <adrian.hunter@intel.com>,
	"sauravsc@amazon.com" <sauravsc@amazon.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-perf-users@vger.kernel.org"
	<linux-perf-users@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] perf vendor events arm64: Fix Tegra410 load average
 latency
Thread-Topic: [PATCH] perf vendor events arm64: Fix Tegra410 load average
 latency
Thread-Index: AQHdiFWl0M7dvmqvy0CDMwaXZi/DvbdV6IaAgAAbbYCAA4LrwA==
Date: Sat, 12 Dec 2026 15:20:44 +0000
Message-ID:
 <SA1PR12MB6773783D7FC609C6C2AEA250A0522@SA1PR12MB6773.namprd12.prod.outlook.com>
References: <86ae7229-cf9f-4aa3-baca-4bf7b1f48be4@linux.ibm.com>
 <20261210093911.1253232-1-jiangtianfeng@linux.alibaba.com>
In-Reply-To: <20261210093911.1253232-1-jiangtianfeng@linux.alibaba.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB6773:EE_|SJ0PR12MB5636:EE_
x-ms-office365-filtering-correlation-id: ce14a0a0-8934-4a70-116d-08df58637db6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261021135927099003|261022105027099003|261022075727099003|261026121527099003|4143699003|11063799006|5023799004;
x-microsoft-antispam-message-info:
 /FoxY/sbbQ4IoDSloa7CkQ0StnV4Lbam9a95fSct5LKWqWxrWZQ/8lzAmXMbwjdGL7KaO46A0kZ6VmTi68VeB7BQfF9G3V5Pp2asSrJCAXMgF+Rwo1GG1C6/8aftTiHYHIHvNM0SuD1StRlpM0LNO6Xoueu5kYIB1QukBOXMeRQ+cpGWylLol8echVEs2ii5PMXVcRv/JKINVULXMONWU3OeNfpriGT1DrRAE3aSyeTP9ZFmXcybmlyfCO7MPfjqVP8H41EFK2w+g/fqL7/ASzQ+96XppcyJtH+v1AMeGi3n9MDXomztSmU5NK4xn/Lm0QIaJ5wm2LDsSiXYNEmeMWTeVOzy9nyC+e04iMdMoP6n82OWhl0ReO9FqZ2jd30tc8xsfQSLXUy0i/IiiJTRRY0lhXGS8cX4rRPFB6BzjiOIgAULBTK8WlRj+IKQhUK1AC/aK3FX64zO5kRzmk6qmb5pYBviWNevScrT91hvGW4j2hc8p+N/1wDMxwV63tGvbJ9ml9OgQMFok5gQ8irsz0+eA1cMZXXISKw/w4F61PyFEKK/rJljGDZqdGvRUEKMMiS5Gd9T+6ilmkivYkcXMnnDC2BsCXsIn/z90JyV+OfxSia3YVHMY27Qgq5jkhv9ZN3qbRepbODTJ0HlenYWSuOaxme2p397CO+kjS7gqxGb2c0xvS2CmifSR9uXM92oJn5uQymBD13m3j6oueUE7smSMwJcPsQ/lguHrixXxEg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB6773.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261021135927099003)(261022105027099003)(261022075727099003)(261026121527099003)(4143699003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?ALTFd39+ldNcsEjKWWDdFYjwsSUBzQvefU9CQhpJzmdEbFS3lbx5SxouZrzB?=
 =?us-ascii?Q?0xx1BLzcc3po6Cf90ltF+hGaKY0RkcHZz2iHOiQtUN3K3xnU55j3eUbxuWF/?=
 =?us-ascii?Q?9iZ8Spxp959+cPdcAZduw9o8G4+QjaQhddm1t75W5avLjSkxto1WxWKGhVBA?=
 =?us-ascii?Q?pmGFNspQfGGv0rL5yjdaR/GHd4pcnbta/ZUyOLuuLqA3v21Lc73cH2mULopn?=
 =?us-ascii?Q?nfBhjMYmoyg6iCWZhnb5IeAhRf2j0UxW5FYU7PlOrZjRkY5wRbbBb7CXN9V7?=
 =?us-ascii?Q?cFh7UatzaLx72P/7b/vltFjwF5De7QzEci4e1Ow5yP3CpIu816q4kedHFs1R?=
 =?us-ascii?Q?wy55lNdJlDRQDFDSH1lJfAigQKyS47n5yMGPwSi2phCr3ulYB45I6dRl9kem?=
 =?us-ascii?Q?M8sEWAd7sXqE4P+cV/K3RcFIZ8nlkWnHTMtQboHiU+FiTvsruJf8JwMvxYow?=
 =?us-ascii?Q?2APM3AZ5iDQRP5pvQRGBF657dlTLExFxC7fyL0UH2+xzyxqoGJaU5vT9O81e?=
 =?us-ascii?Q?uGB3UEqUkf0o53c/zcjxxXvU646C/1CmEqzrsn2iXEWM+RBh1Mhr0kmclKIi?=
 =?us-ascii?Q?xtsVKWYGs+MA+G42z1XTo5KpQdrw5l+L0Hwg4fp6kFpsWEW363ziifaHUesl?=
 =?us-ascii?Q?hjNXrm5aFcFcplveMx7vsc4OP1ZxsGU9qIu9iKBWxejlGknKpKbtUx1qPCqJ?=
 =?us-ascii?Q?pyRXmM0nmkuERJ1KHMkyycHYssS70VsroapDOSbHVFoAGpNiZQRxTZFeXCGP?=
 =?us-ascii?Q?D14XY1pgsdVC3PFdunml9pC70hSQwE7gN+eIAdiuseRtIYRBKpJ918Xi9p3L?=
 =?us-ascii?Q?BkQFixmFL7TJBWkhZeZgON7VMOVJW6mlOQRUnQUVHnZLGz/y2QodSNrnTrZI?=
 =?us-ascii?Q?tbQliRB95qTCrgB1NDyePd8nOak3DBGZXEw+GeuUfPTkpF1Glf2+mnbrjy+P?=
 =?us-ascii?Q?lNA/bIf+b+cay6lNeD+GQF1XiyQNiSbz28GlQt8Jy+gRZG0bfJYzSOhF7T35?=
 =?us-ascii?Q?vBpku7/WXdB2GjSmFWv+PxoUhvnm2Djg4oPCNh3tJSMJAe6fCHgdTMklGkhI?=
 =?us-ascii?Q?NXQ1K02u6ArbniuZwHeTPjxSgm9r61dJ29vewVVDEb1f+++5NmNbioBnCtJ8?=
 =?us-ascii?Q?wVCI6erB49RAlF/ZStu3eCFQZstdqy0spBRgDpFGOHsa6PJWyRxt/L/+phUJ?=
 =?us-ascii?Q?GKUXSVzPe505p+XwDfwmtFWQo4EHy/6VPRe6YSB2zZgKH8TE2KrV9613RIA8?=
 =?us-ascii?Q?YIyUu15hA9ESsEJveX494H8qJCt7QfdOuHLjyN75Lu1MZAjr8U7Teds7UXEA?=
 =?us-ascii?Q?tj/8JxlYC2/IkY1+ILpBNKkmNQ5QT2hJML2JgsxcPPmP6tjFtzBmJsnPWfpX?=
 =?us-ascii?Q?BSMOuHCKhuyJPyJRvy2WbNEpUZjr40RwzEY3HCLrHsrfVrPd4xqpKvQWF8sP?=
 =?us-ascii?Q?U4CIRu5D5HXiia/Ean0SAJ07TJgWodl3krJSOCNEBienRok46JJ123Ss+l+K?=
 =?us-ascii?Q?ZdIe8XZxMe1B07r1gWuyLaIbBA5D60JXpAwD5xcLzUnSkVAQOqrqfuaeUaUC?=
 =?us-ascii?Q?nkiPxXt9QT3GtcW9nZDPUaXC43AZbUdnogXHnKvWtL1zcphhJ+YJxeN8o/4S?=
 =?us-ascii?Q?ffc23c71QQ4jbEe4tykFOUdGk/nVV2WMS9TFRQaCFZ4VtdQ8bdPEIV/fWhJl?=
 =?us-ascii?Q?BzVcsRKkKs7xEDucrhryCklEwA8w7ThRZR8ldPAstVIhX4eJZYcUI4ngoukl?=
 =?us-ascii?Q?kRAGRf2m8Q=3D=3D?=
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
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB6773.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce14a0a0-8934-4a70-116d-08df58637db6
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 15:20:44.3192
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0vd8+OMNBO/pai7yg+AvX7O8A9JJP9tPE259n4LCo3UscXGcBYn0WL0HzqCAGiChlePQPy5RZe23pJVSKsQ2vA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB5636



> -----Original Message-----
> From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> Sent: Thursday, December 10, 2026 9:39 AM
> To: tshah@linux.ibm.com
> Cc: acme@kernel.org; namhyung@kernel.org; will@kernel.org; Besar
> Wicaksono <bwicaksono@nvidia.com>; john.garry@linux.dev;
> james.clark@linaro.org; mike.leach@arm.com; leo.yan@linux.dev;
> peterz@infradead.org; mingo@redhat.com; mark.rutland@arm.com;
> alexander.shishkin@linux.intel.com; jolsa@kernel.org; irogers@google.com;
> adrian.hunter@intel.com; sauravsc@amazon.com; linux-arm-
> kernel@lists.infradead.org; linux-perf-users@vger.kernel.org; linux-
> kernel@vger.kernel.org; Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> Subject: Re: [PATCH] perf vendor events arm64: Fix Tegra410 load average
> latency
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Thu, 10 Dec 2026 13:31:01 +0530, Tanushree Shah wrote:
> > The change looks correct to me. MEM_ACCESS_RD_PERCYC counts only
> > outstanding loads, while MEM_ACCESS also includes stores, so
> > MEM_ACCESS_RD is the matching denominator.
> >
> > It would be nice if you could share the load_average_latency results
> > before and after the fix, if you have them. They would be a helpful
> > addition to the commit message.
>=20
> Thanks for the review. I ran a before/after comparison on real Vera A1Z
> hardware (NVIDIA MGX VERA CX, dual-socket, 352 logical CPUs), using a
> small
> load generator that produces pure-load and pure-store memory traffic.
>=20
> Measurement conditions:
>   Kernel: 6.6.102-cbp.git.7dad66dcf.an23.aarch64
>   perf:   6.6.102-cbp.git.7dad66dcf (with the Tegra410 vendor events)
>   Events: mem_access_rd, mem_access_wr, mem_access_rd_percyc
>   Load:   64 MiB buffer, load-only or store-only loops
>   Runs:   10s and 60s; both durations agree, so this is not sampling nois=
e
>=20
> Average load latency in CPU cycles, computed with both formulas:
>=20
>   Workload    old (RD_PERCYC/(RD+WR))   fixed (RD_PERCYC/RD)
>   pure load   2.7204 / 2.6743           2.7412 / 2.6923   (10s / 60s)
>   pure store  2.5791 / 2.5482           2.7600 / 2.7246
>=20
> The old formula under-reports load latency by about 6.5% on store-
> dominated
> traffic, while the two are essentially identical on read-only traffic. Th=
is
> matches the intent of the change, so the fix is doing what it claims on V=
era.

Thanks for the data Jiangtian. I'll check with the CPU architect and follow=
 up here.

>=20
> If it helps, feel free to include this comparison in the commit message.
>=20
> Tested-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
