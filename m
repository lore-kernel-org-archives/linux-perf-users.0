Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796388514;
	b=Rg84Kl5hlTzaySHc8PLwSZw4T6aDuHmQd+7o8f4dTftJIb8OJ1gf840ISGt0PmK66PcR
	 47wHyyvBmcXjfsPdnCSlUhAwq9qM6iOwIEfDry0bw5tNwQtysGBK03pnysVUiehMmEbk5
	 Uyqdr9tz9Bn9MYsDKv+OOxNI2RWngSCC0zGu4K70Bg9PbfiF4LB+j0WHREgnsx3+CCmZP
	 DEelmMBCqaqJ3aBM0FyfwT5WWQ1hMwMWTbWqhvFdTHloA2ZBzweEJlfzbkVJ3Ty+7Nfkt
	 MawcNTo28C3Q8a1UaEQFJjHifBa+cLQ0Z2hVsQlgKHIxsa4/SbYM6zx/53CYn0wiGww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388514;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=ngbzTbraR6KesRo8HPASIfEbVdfLOxnoTN4zGJovLpM=;
	b=i+KDEQ1Yekp5pwynY/2st3ffD0dlhH4A0TckVdltjI83eDi7LSF3Yr8dcdVw8JYqTCxZ
	 GS74T6+Yfd+/NF8z8ha9R2e8TmHRdMYXmyUK096v5iTc7ULNcw7eMA2Vl5Owj62HmnueD
	 YOEGIEVrcXnm27hNzhoYBpZpccKga6d7KXivssh9plp4LfabubA7vhuN+vE2ruvAlxNqL
	 mskV8oCrWlbcTxJHBbrQUnG4rvulNYokWtFcA8xtl8j8ad/MpIyuiICjTPtZsn5mxnlDZ
	 8/o+A9m4U1iGcv+o0ZGs0r1CZ+UIPmvJMVPUov5NI8ZDlyp8fnRTG+TSLqZ2gNkfuLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nqw7DeLz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47521606A322;
	Fri,  4 Dec 2026 12:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47521606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nqw7DeLz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796388515; x=1827924515;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=ngbzTbraR6KesRo8HPASIfEbVdfLOxnoTN4zGJovLpM=;
  b=Nqw7DeLzstGPUSwrOAkWKg/6BXxqYhS0qCctfmmSXy1DkGtyHcgKq9Ee
   6BsH293xvAbucDH9qqA7ANC1Y7l2jsBW5l0TQB44u1qryQ/OmAJQeAnEa
   5FXHtdsIC1uUJ+lHtLkt0iSMVT6v2+rSymygnLKHUt61yaeJZJPvrpIU6
   BED5B+IZum6yh0f/qeSWftG/TSgBH7YFJKeoIotEGII/vRRQhziMlIxuH
   65dR8a6D76JGbdIx8/QVjH0Ay5HLjKq45RncTbkrgVy3AenCbt/VZegB8
   +crWx95g5gvilZTWiGAaYvtlrYm2lSPNe1WLHhrf/k4hOnM97tlUugzwz
   w==;
X-CSE-ConnectionGUID: Dc9kK1KPTRyIJCysL5g1WQ==
X-CSE-MsgGUID: j6Bt/7n5Q+6bAOFrshopuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5306397"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5306397"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:48:03 -0800
X-CSE-ConnectionGUID: wyae5lVTQZacsjkDI2nZqA==
X-CSE-MsgGUID: jMKZ7TunTQKvklDF9swg9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13890214"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:48:03 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:47:27 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 04:47:27 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.50) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:47:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Br8Ggd2jAFMk/jGQGN6X5FYMPoWUvP9N43Ljw3nHdTb70cNqC8n3j3Tpgqjj/mpxo12+/V7s/l1n1vsL/2wcOHknel6Y1HLHdSZ6aAzsIlFJB7gxzZxnOi4Eu0Y7eyv8uCH8/m1IfdW8hTdl80CW135uFWpoqUMa0o7BFUo1Px/EiNay+xnjV6K04IYCCBS2Gh0cmSG5pBBzCTx/P7e0zpA2T0yCDkkyWmsDbiu5KXNcUVvImjKMmxm1GNAyB+nJ6SJwqc+ufKtmn/qx8UY3uC1LgSKbi2UVOaEvF+caA8iNeUQiyjERA9ER4mS1O8Phza8JNLTwfz3EkapWxFbydg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ngbzTbraR6KesRo8HPASIfEbVdfLOxnoTN4zGJovLpM=;
 b=zTT9z8twWoKSHKxfA4Zg+rjhlSJsG5Prr5n0UlPkxbNn6r1NBPvuGx+jTZkIuc6kARl1F34SjieStsRkYCCn1t0+RkwtepgXMqAxjD+BhhoLAiwPhKJ7GLgo8RyuKlWxUxJoDAAxYUGyFYdQa/JyuEMpJgJ/X4qS99gY45MRA5WAWRmL+Bxpvi8CPBL3npq+RQ8r9jjKhzRvmB5j2luwZZhH8dOHKCO4dxuPYha4bj/6AwwkTmsVqbfmrTTBKDnEEmn9VWkVIIKyH8mtO7SeADs/m8Uo6DVpNWBK/cZOwx/MJdmigKhqG69G9f70uu1n6DZ12B05xFX4o7eDJO3JNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by IA1PR11MB7774.namprd11.prod.outlook.com (2603:10b6:208:3f2::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 12:47:10 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 12:47:10 +0000
Message-ID: <2320f3f7-9da8-4f6f-8141-b54b235ca315@intel.com>
Date: Fri, 4 Dec 2026 14:47:05 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] perf intel-pt: Save the reference window used to detect
 snapshot wraps
To: lirongqing <lirongqing@baidu.com>, Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
	<jolsa@kernel.org>, Ian Rogers <irogers@google.com>, James Clark
	<james.clark@linaro.org>, <linux-perf-users@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <20261116092650.1714-1-lirongqing@baidu.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261116092650.1714-1-lirongqing@baidu.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU7P189CA0028.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:10:552::33) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|IA1PR11MB7774:EE_
X-MS-Office365-Filtering-Correlation-Id: 7dd2a7e7-3799-4da1-3d5e-08df5204b675
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|11063799006|6133799003|261009223027099003|22082099003|18002099003|921020|10067099003|56012099006|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003|261021123027099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: xMp/ecitwZcJWePIE9zJbGeM6VoGLuwV0Oqun7ItiB8WFVHhgvP1PQ20eD5lsntdnXtLw1/G9Gg2SNja+ZGCv+/079nGQslzZPPoScNFvARmfPq/Q9hl9HcfTv/kj3cRVvRC7lkGc+PyVsqjG/knDR46i1dWUEWzxhOsj6Cx2yujjrqTfCd8LQeTTOGwE3wrg2IhYEEy//vclxIJ8cf5X2Sr4gbABxXP0MKB/3Y19Yw+dZtgqMTW5s7dSbOUJOlSeMV7olgv+kylEk8Vq6fUgqC9ZrX4D1N0R2qSElqbev4X5EtZssnJYS6bTbbsN8vSGRj7P2dnIUgS7qeesdDey8u9agg8DyPjP4U2QMgkXV1qi2mTIjhwqV0AKWbblaMcY82Sx6v+JhueydimLURJx+747YGJiciREwkBa/G+VqANKujOE2dm907A/e9O/9k+6z1g0RR+JAiHpZdZskLmIjwSy4K8kWvoTcX/HmsUawgopEo7b3NVDQgW323XV0ivUU0yFTS7DB9NlVKRtUgx7Mbt6ChUthwANu3s50JThTYclV4gv43FNlbL6aYbfbDc3UBk2Lj5+VSTckQqW27PjZwdC97Wk0369JOLDduMdTVmybuLR+jTTUmRJRTB4E54fpmkY79aUsYdPJ4+xgc0AXsgaqN89Zw6HIJe0i/jt3oiLgcnS369DlwS4S76THkNFaWdIX/UT1ofkzG7vn/snw==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021123027099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bTVuZFQ0Sm9Oa1pmeVB3T0REcEVXci9Bbk5ReFVoZEN6UmRNaUVKcWJXQkF2?=
 =?utf-8?B?ZnNCMEZxN1hDSDJYU3lRc2x0eTR0b1lPSHJLVXhhdVNqMnVZamFLRXdJU1di?=
 =?utf-8?B?SHdGbWd6SGt3dXNOdEpCTi8zL05rTU9IL0wvYVgrL3BiRDErdCtFeEhUemJx?=
 =?utf-8?B?Z2ZXZjNKVUwxM3k1Lys5MDhvc2dpeldhaThxcjJ1U1U5YkhFdnVuZ1VNZXAx?=
 =?utf-8?B?NEJHQW1VNldJUVVTQlVCNHRyTmt6SndramVSamlvcjNMZFR3R0xvQmpVaFZN?=
 =?utf-8?B?cHhjZUkwTzJ0ZlhQNVRYK2pKbk9UVGhkZzMwSzZqMFpYQnIvdVREMk9RR1c4?=
 =?utf-8?B?MW9EVDdLbzN6WXdzR2I2ay84SGs4b25oMW5NRTZmYkx4YzRjcVdHMFptc1Za?=
 =?utf-8?B?a1doMEQ2TXhMc3B5Tk9pQm5FZmpCU2FUQS9xQXJsUVhuNnA5SnpVVEhqY0xF?=
 =?utf-8?B?VjhCU25RTjRZZjkwWmhia2lydzJsd0RHMm9zUTltZUVBQjRkOWZqUncxZ0Zq?=
 =?utf-8?B?NEFGcWdiNHBjTXVnVm5hcmxUczVML3hEcGFMN1d1SThtV0tYekViNlQ4K1Nu?=
 =?utf-8?B?eFVoQXB5dVA0cDVZL0x6ckppR2VwQXZhV3JLdURnWnQrOUlROU93UFdNaFIv?=
 =?utf-8?B?ZzZxVHFYZUxLa2JQc1Jhc0x3cTA3eWxoRHFJd0Y3a3JuaWo2dlVWSzFqazha?=
 =?utf-8?B?OXpPdVlOT3RyTnVnOWo3ZHRnZFc3Z2cvOXY1STZzVUxsS0w4Wk9oQmJpZktk?=
 =?utf-8?B?eTFLTVM2VmN6ZW1aV2ZGV1JQVE5tTG1UMUV0eml4UzZyb2hueFowZFVteXJt?=
 =?utf-8?B?ZlVDZTczT1lQMGVGa3FOUGRBQURVd2thdmpyVjRIWTJIZ21nVkNxZGxNZm10?=
 =?utf-8?B?Sy9lcHg4NmVHZktVelVxamYzZkxyOUhrbGpGUzZTZ1VkeHpPS2dWcXo0ekUv?=
 =?utf-8?B?QmtFOFJrWjVuSWpZV3dPR1pXcGExV0VYN2hCRFlHSU9vUW14dWs2eWtpbThM?=
 =?utf-8?B?cEZGZlcraUhvbHZBWURkQVhGZXFsUEhkTWxESS9IUzlMTVk3bXFuSCt1bGZr?=
 =?utf-8?B?b1Fua2dUUk5QclBCdzdDWVc3WmYxR0FYdzFxbXJrUklSeXRtTW9adDdEUlQr?=
 =?utf-8?B?V29VWVNLZ0JMNzN2eHJVdjRxQndMTk4vQzFXY0c0Nmc5dEtaVk1zN0RhWFdn?=
 =?utf-8?B?TmlablJPYlhnMHBYbEZEdnZDMlZRdXYrTVJtSHZjMTNRNEpsbFdhdmdONXI2?=
 =?utf-8?B?dFAyNXJiU0YybXhId0Fyc2ZLQ1ZENmEwdFUxcXhsK0lYNCtZaktscDRERm1V?=
 =?utf-8?B?MEQwQWNCeXlnNW5wYW41cjJKSzFCQUNNRTY0VURVKzV1WjN0NnpscmJjejhW?=
 =?utf-8?B?cXg1NzZ2OUY4NVVqaVhVVi9pRmVNNmNwZTh4TWFSMHpFUGdPakUyQjl0TjVI?=
 =?utf-8?B?dVNCS3FqWDFhL0c5djYwUldIQ0krbmFnL1FyLzVDQS9JeHQzNTlhTEhUYmhr?=
 =?utf-8?B?UlhJN3NQSXJ3UEU3aVppd2FBVjdUVHhNRW9vK3ZpT1BRZW5VSi9POFNhOUVI?=
 =?utf-8?B?QXZjRlo2Zy8veHBlYUlIWFdNU1R5cElDc1lOSG1pVjJuaW1xc3hNVG9CdSsv?=
 =?utf-8?B?d21ERUIzSXl3K3NUOGhvYkMwcG1KdUZWSC80VS9sdjJEbHY5ZHJpUlRPYi9K?=
 =?utf-8?B?S01Mcm1uQTBJdVp5NkNRTVJ5YmQ3SHJ0UTdjSlhrZGhGa0o5Zk8rbk1FYkNL?=
 =?utf-8?B?ZTN3WjF6WXk5MHlHY215TFhRRDhNSkxTZmJhclY3a1Njck83bHpVQ3daTkhj?=
 =?utf-8?B?NWR5Rm8xc3dud296TStFOWhKeUV2NFJZTGRtUnRlbXdMa1BONDBnZkpKYnJW?=
 =?utf-8?B?KzUvYzFzYVRNUllCa2JId3IrR3hsWkFRY3dIdmFCVWpKcjE5WE00bUQydWpj?=
 =?utf-8?B?b3VkR2lPYzc4TCtnZUxxU3JBS2xHZC9YMC8yZGRIMnF6Y3VqcmV6WVllNC9z?=
 =?utf-8?B?ZHhLOXVyL2tVYkh4eXhpRHNKM0ZMbW9TUE5SQmpwa0oxOVI3UlEzZVBpeEdE?=
 =?utf-8?B?c1VjRTVtZ3RGRWFxZzZiMm43cWFqVjJNcmdUSHV3a2pPYWNLZGF5M1czeGIx?=
 =?utf-8?B?TTgxOEk1QWxSQVMxVnZYWVI1MXdmc1N0V3NydGFMRzhlS0xrK291dk0zZisr?=
 =?utf-8?B?UFdRS3IyK3h6MkVVcGxWWUpUbUxRV3pCOXoyMGpTdlhxWUErYlNLOU9CeDNU?=
 =?utf-8?B?YUR6Vk91UHhtSFB0L21zSC9FM0Q3TWx1TEtZQ0tRYmM2emN2bmRjUTZiVERN?=
 =?utf-8?B?VjFIa2QxenJqSUFXY3ZYZmMzQWg3MWFNR1hFSGlNMm9KaUFwVzluQT09?=
X-Exchange-RoutingPolicyChecked: AZgBGuzDD9y9sI05/clLdGjKVFtQ0idEMwODIlwJ0X+oTf1y5BMIML/nQPsp53ZbZKiE2YkY3rx+t5S71idSFuumeMASssnOJ20YaKUPyBMG+GqqOCu7h8r6jVJUz7t1U06N87yKKEQh6aQRC99FmwX5Rp0qGyKc7nPL7BYbLuygTAkhhwrH7YO22/IBBBUZUzZwiNvxC+NXk1cf0STFsWuyu95N043Y4Y4LKDW90pGkcQPsx2Kedv5Q4mRo9n/2QDpIcpIIL/daqjSKWJkXGN5V6oRC8gx0AgHUhq2POkTJUiM9Tj9qtKQFFZrCeH1t91y+8fX3Ez4ATpxxVI4kCQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7dd2a7e7-3799-4da1-3d5e-08df5204b675
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:47:10.6481
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GZUKLHluqT/WMTItqu6IT2OhnehZWyhMsvyHWLg27yuFTDYsXnXkaNay/WvUh4A3rqSIpd2NnVuBXP+nxVfjsQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7774
X-OriginatorOrg: intel.com

On 16/11/2026 11:26, lirongqing wrote:
> From: Li RongQing <lirongqing@baidu.com>
> 
> The snapshot reference offset is initialized to the end of the AUX
> buffer and does not change. The comparison checks that fixed window,
> but the reference update copies bytes immediately before the current
> head instead.
> 
> Two snapshots before the trace reaches the buffer end can consequently
> compare trace bytes against an untouched tail and falsely report a wrap.
> The reader then treats the buffer as full and emits stale or unwritten
> bytes in addition to the new trace.
> 
> Copy the window ending at ref_offset plus its size, matching the window
> used by the comparison.
> 
> Fixes: 90e457f7be08 ("perf tools: Add Intel PT support")
> Signed-off-by: Li RongQing <lirongqing@baidu.com>
> ---
>  tools/perf/arch/x86/util/intel-pt.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tools/perf/arch/x86/util/intel-pt.c b/tools/perf/arch/x86/util/intel-pt.c
> index a533114..5e38b9c 100644
> --- a/tools/perf/arch/x86/util/intel-pt.c
> +++ b/tools/perf/arch/x86/util/intel-pt.c
> @@ -1091,7 +1091,7 @@ static bool intel_pt_wrapped(struct intel_pt_recording *ptr, int idx,
>  				       data, head);
>  
>  	intel_pt_copy_ref(ref->ref_buf, ptr->snapshot_ref_buf_size, mm->len,
> -			  data, head);
> +			  data, ref->ref_offset + ptr->snapshot_ref_buf_size);

'head' is correct.  The problem seems to be that ref_offset
needs to be moved to match i.e.

	ref->ref_offset = (head + mm->len - ptr->snapshot_ref_buf_size) % mm->len;

Does that work?

>  
>  	return wrapped;
>  }

