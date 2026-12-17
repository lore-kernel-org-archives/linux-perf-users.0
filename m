Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504963;
	b=Wnk4NxXwS/eFjITvyDFIzsLn0/7qqy06Wbhs779BIscRu5l988bw5Ipejf8mSmKZtOv/
	 U2HWal3MRm2FhaXECpOKVVLPGy9puS6AahsS9pU4jycfnuG2/FJyb652BurL+S6LCOG4d
	 QWF8l/90fJrUXLomNNtbQLpqhhFVdgvaqlZH4WYBdYnca7HzrfGNtcCvhYsDa7/BUG18G
	 nUqJti/MLBKUwERPpf4wQnsKBVO8UYOxh5CNf4mCJPMFMgSlFk8rDjclOxi1IufZ4Rywi
	 CUKR9dHkY0d1zbuwwJmYsxGvIqiVTmCoD1WP5ByzUR/UmPBlq0972fHopD7B73rYHXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504963;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=HWic34SE7cJNGpyFMPU2GpluHxPYaNOwPGZFssvAsec=;
	b=UuvnqqWDoHYpiREytd0HjIPNTcIlJGnchvzFWyVSBp7LcfatGl2dxPZSG9W3yOIyDGza
	 rDFQLL7AOeRYK6UzeE24h1BwqErc1uW+aQeT5IG1/gvlHG4xg9Y+vBgJpCaG2rn9UGID/
	 mTPsOHHKvrHBCqIOx6PEVH11/ahAPWlgnUMng1aV70jEkgoUWoceD/ZLBTfObrY3414Xk
	 q5FM9iVHSv+DI8fu8peSBCPIVP42MlU8mak7Bs27Mx9M65kODKYErP2Xpkgasa6OTB98R
	 ZhNI9VS63TUwoIRGZWwPVlR+U4rD7EXHRUlaRGGLLEjy+MVkJH1tzV7QGkYWpP2KtvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N7DMjaYQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C013606A332
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 10:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C013606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N7DMjaYQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797504962; x=1829040962;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=HWic34SE7cJNGpyFMPU2GpluHxPYaNOwPGZFssvAsec=;
  b=N7DMjaYQrkzEztFN9K+8fpdWc6FTMzuknKO7o/q+TbeNvUrzemhr2JMU
   KHVvQJL2lhJHwfFQ5KyezM/vQ8IDhKFDT1rPopw6fZuMkNtqib4JS311/
   5GTBgvJM6H4ZcBj1JJyJqFu6dkm/GhiXhkJKyGdrjbyBBJOCJHpJUTzEO
   6mOHGqMozGDl3/a6bRQ1am5XlKSsLoixlcfOc0PqwyHkFAuIdbM8ZlGB2
   7qXXMBYBw3lOmmipi+rx2cSuUpgIbV/Z2xpaUJOqCa4L9GlrdvtQClVFb
   Lfkjx4Wz3CDJIxou7UBxg+q0WTqaL5BZZHTMO6FwUMc9hOwxyXWUy6ax1
   w==;
X-CSE-ConnectionGUID: x+RFjNTESBi6tCvFm0xqVw==
X-CSE-MsgGUID: MXx5fsCCRaSGWgdCwonqrA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6561773"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6561773"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 02:56:01 -0800
X-CSE-ConnectionGUID: C4KKOZNoQXaTLaTVbj/Ifg==
X-CSE-MsgGUID: vEFKPHF/Q5KJwBIIw3uwVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17573715"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 02:56:02 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 02:56:00 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 02:56:00 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.63) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 02:56:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A9EMclEqoYBpeufzt0HuxLAu4SSPppKlNbrDuESnh/Co75IrO/h4yMsK8/A7vEwWpPVYOexJ807UufRmDI+DUrxg8Y8o433cMhUdnwfgBDvXqQ997pklv+m/UcpQeqOeeI1CQ2tuFqnjgn6r+MYCAM72qZtQHlOHQEAZzacJN4gRu2KMsL4Qj+WzRXtBtU/NX0AKLNvcwPMlFa5IhX5rbYkAxiqRotEmzCaBRIv5VroKmhvse45c0GfxXrGvGWMMFT3jm3B63sj63m/a/g+skF/FppoN/y/VpBEbVIyoXjag7YWg0kRXRU27lehV1jWrUlhlYUQXY0ANTaVWtCYKDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HWic34SE7cJNGpyFMPU2GpluHxPYaNOwPGZFssvAsec=;
 b=R62nHHTewTjTpB+Kr3uW2xa0zzvgzU3dSIJoSHYki0aMjuhTjnkVYweM61kroGoeJJrgEvgb70jZPSFuXurMn5xgaqOAWo2G/AWIrf3INhBrPikeLIlpzoj2XEiU2644OdRCQRh7U0rAROuKTLwZB0vfsgRSmySt69H9LsEd7tSgjR4RKitC9D3FV+QlQDZkS1Y+Y6112Qbqp6Yi7x4ON5Fh0iohPVuuM6nOYd9c7g0JYsRbrt64CyAJIxUl4mogNDONCmutVwduY5qe3fbubQZMytJ5bdCXNTZTXn+nf+3JmtKJMPAgrNhdF00Wi5oyrcKSk1+m6z+EazSEBY23RA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by SA2PR11MB4825.namprd11.prod.outlook.com (2603:10b6:806:111::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 10:55:56 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 10:55:49 +0000
Message-ID: <45c5cfce-e065-4de6-b1e1-4d9db04e4eb3@intel.com>
Date: Thu, 17 Dec 2026 12:55:46 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V2 04/14] perf/x86/intel/pt: Do not enable tracing for a
 stopped event
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-perf-users@vger.kernel.org>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-5-adrian.hunter@intel.com>
 <sashiko-outbox-273638@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <sashiko-outbox-273638@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZP250CA0017.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:5ba::23) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|SA2PR11MB4825:EE_
X-MS-Office365-Filtering-Correlation-Id: 27a4b3c0-8cec-4ebc-217a-08df5c2c4fc8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|5023799004|11063799006|4143699003|56012099006|6133799003|3023799007|18002099003|22082099003|261102123227099003|261021121427099003|261022075727099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: TKV9aeYlSSWI0eC4i9LJh56uwgE5EaZYq4KNDLoRgVJeMaDAHzoR5mzyxmkEZqJu8TK4U9SL1oBaYU0E2a2f14q7BpBNwxZ2BlGpgertRA/dqYZ+9bfWklaYeLKZmPTQeh1ObpN9C5Y0v+UoCEFOAuwnWapp8KnB0DKvHzUwVtUq0FjQjoe1j6xzWL2dqrmToO6udkOTeOAdAw/35NIKw0VnLepEkrfNpfk2sRWEGvzDxpd801MvbmGyWkl1PVY6sYTjqlbELU/edPW87C7YlyccT3WWkrisID5o0avfpmnqPJXDvGi/Sti0vvIxCsz6QkApqI78RVeyNda2yEqjodNo4mSCcqobOXcqq87Iov+rHbVKwCfsyaEjIsLGC7n3ai80nUrSahk9SWmU3TkDNzl8Hi+rIxOAoFMKCLPqSf65oUg5FomqDhoNAzy7PmW+nxvTXKNbj2LxNXdoJiHk9MrMKSlUpwRL17W1qEu3r3sANQNBHA75pL5jxOcGikBc8UjZHp4nKo8TSg21uppRyzNfh7WDB6IGtcOjxigMMW+aLka4hzrXyb2kjNeHAGqr/C65Wff4N5ibRa2N5BIfu/wWoNHrof1P8JV99fkZ1ztHaScm+Y36PGsMxIF2clt4
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(5023799004)(11063799006)(4143699003)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y1dLaXpPRkl3SXF3NHd6WnI2QUR6dUJxMDBTZVp0Z0gyWGdXYmozRmtyelNP?=
 =?utf-8?B?eXBBWnYzK3hnR0thQXlxdkpLME5nY0YvaXFVMEN4MmlBakdObzd5aFRza1JX?=
 =?utf-8?B?ZDgwQ2NUS05yUk9RVncvbHlYZGVXTlgzajZaSHNVRlI4QTV6M3hGZWJBUHZn?=
 =?utf-8?B?RnIvcW0yZ2JTSUhFODloNS83YVZFeXdNY3A4RGRLOEUra3FuZUZlMmgweHRt?=
 =?utf-8?B?eEIxQzJKSDRxZkROUDdMdW1QM0NDdFI2M2hyN3NtbGsrQk5jL1BWbm9tQ000?=
 =?utf-8?B?ZDRWV2VPdGloRHNvbnIvMVlTbU4vclNOc2hDdU55QkxKbk0rTnI4ekU3ZGxo?=
 =?utf-8?B?ZW5GOUpOZjJSeHU2VENMOU5wWGNVRnZ5c0hmS1ZpSi92ckxLYzVEV2VMQUhJ?=
 =?utf-8?B?dG9HaDhHT1ozNXRrZTVMYjhHb3pqTURta1MvemIyT1BXVG01djQ5bHFBTGox?=
 =?utf-8?B?SHpHY1VXblQydU80ckQwVTlGQkJNb3pqN3NxUjBWQk82VVJoSHcrdGRkcXF4?=
 =?utf-8?B?QW4wcDFpTzlPZzMvN0owUnllMTRscHN6Z3B2U3ovaE5xanBrMlVGamQxN1U3?=
 =?utf-8?B?UjlnQytTbmswMFdiWFBmcDcwY1ZIRmxLUWpLWnJwTWR1ZW9KVWhKTHJCOVB2?=
 =?utf-8?B?bnBmZmFQU2lwM3NyUVc2Q0NUR1ZYenRiMlorQmtCd2F2dWtHRGlzY0xMRVlP?=
 =?utf-8?B?bHZCVTZsQWROeU9hYWxKaXdaS283ZjA3OXJFcTFZMmxVcDVhS3ZDd1E4dHBF?=
 =?utf-8?B?bzZyS3JtNDFtU3UxeHQxSDk4ODVYTkdPeUtOZkwrVkRkUmZIRVZXQjFJZHpq?=
 =?utf-8?B?b3BQRzQzWHBTVTdQV0xKQnk4clNBQjZWakZNM0pnL3JkbHdkUUQ1R0tlRzc2?=
 =?utf-8?B?Ymp6dzJMRzBtU252TU1oRnV3cXdRWDVOUkVFdU5LclE4aFRHRi96VEVVMFZI?=
 =?utf-8?B?aDMvL1ZtemVIVU1EMU9ocHFJS3BOL1phc0QyZUNRZzZqdlJoVEdwUTVva2hL?=
 =?utf-8?B?L1F3U1ZyZnZrVHhiV3JoandhWUZiOHhsM2xrb0JFR0FzcnB4S09oZ2M3akg3?=
 =?utf-8?B?d0FUTWV0UmFCU1F3emZLTnM2bGZ1Rm10N2FSYWYyQkFENmdUZmZKZndieklZ?=
 =?utf-8?B?SGN3TFVxMEFTRkl6YVBWVmg5NXVCTWhCYVlMOW9zelVaVFFkVmd6V3R6Kzlr?=
 =?utf-8?B?aURFR3ozY1h2V2V1cG94ZzYyc3dYbGdmR2RNdVBiUGtCRkdESnNTRHpvSWVy?=
 =?utf-8?B?cHFLNG0zb0t2ekkzMHhBUnRueUNqdnRzbStTK1E5VVZCNnFaZlFMb1c5ZThY?=
 =?utf-8?B?QlFUSlVxMk9VNXJYaWtrZFM1KzJyamxMWGZsRFMrWXBncHVYQkNJRU9DdXRF?=
 =?utf-8?B?TE43NWpPbERMTTVWMlRhbGhTRUl6NEFxcTRzR1hvUlUxSE92NXU0SjJTRkFK?=
 =?utf-8?B?Z3lSWEM5TjlzbXhyMDI1ajBFMjRoUFBJUm1UK1FhUmhxWWF6RkpQcWdZMlE2?=
 =?utf-8?B?UFlxeTNRN3EzQ096elBEcE9mR2ZRQ2dFQU1YQnlaeGowNGlNU2V1L2dKRTln?=
 =?utf-8?B?OFFZV05KTFNJVDFBLzk2eG93eU9UbWFKTERwMmF4bEh6bEZNN0I4YjNHNDR5?=
 =?utf-8?B?aHhOYzFXYzNMWWlmWXYwUWJwejRVL1U5bWRXV253Yi9WU2tBYmo2dU5nWUlS?=
 =?utf-8?B?ZTVpNmUvalRycTJJTFo5ekVIQ2JJK25rb3JyZ1RwbC9DRDc1alVlbjQrdFcy?=
 =?utf-8?B?MXJDcjQrVDYxNmNjS1lHVWI5WmsyS3ZxOXF4Qi9VSkVPRGNTNUgrdUw1VytM?=
 =?utf-8?B?R01ESXV6VWNiQ3dSMU1EcUFaQW14OVc4UDNCZ3hXNG1DUnM2dzJ6dGs0TzVr?=
 =?utf-8?B?MG0xeDBnTVhDZmxqL2QrK0VNUzBjRGg3ZGVKbWFEd1FWQUY3dHNSVDZ0ZjRT?=
 =?utf-8?B?Nit2ZDJ6SUdIK1F5U29JVWw2S0ZqNXBMZzJ3UUU5OTQxL1ZrRHhxZkg4c2x5?=
 =?utf-8?B?ZWU0U2FLSjUzRkpXbEc2anppT0VLUnNRem5rMVpVMXRuS0FYSVE4bVl6SFVa?=
 =?utf-8?B?Wk9HbGw2d3VWaTczelFXUHV3Vmt2MVdaSFB2SzdKMTdibTY2QmtlUkxpNWxU?=
 =?utf-8?B?cnRCNE11NGVaZDFkbDlab3hKSXlGbGxTemZPNXIxUGk2WTlMai9LZm4xWFpk?=
 =?utf-8?B?TGxkVzFFdWhJWlNaVjYyditWaU5RaHVjWXJ1VGpSVkFFbVVVTCtuOVZqQ1Zp?=
 =?utf-8?B?Y2JRRW5EdVZOc1FSeTd6aDJTTlNvcmwxcHdqME1xWkhackxDdXpacS8xdDBP?=
 =?utf-8?B?VE9RcVp0Zk1iTFdJdkROMldSdHp5N0k0NlJCQlVLMXNSQnUwNm5rNzlkSW84?=
 =?utf-8?Q?CEWLCVl9D5+2B19M=3D?=
X-Exchange-RoutingPolicyChecked: VFs5hyVQWngfMnonPqPj3eRJSWQBapfjiTwkHPA8DbaShTvGHIY1OWD6QbMLbEWpBSZfgy3TdHSk71DKIhIrbwHVZ/TZQikfwWMKTQbUybdJoObYZyRXFLow6PKdq+atg9Kdz54qjTr+n9aB5tHgWtoueqGdzmkyZrSJ26myAv7jChh/XmqdH+2uNXaZhS6oMLEgYBlZCeUdr4nzWTrAdONZAfqahLzR6o9a/ro0ty0/BXzqcIMSNkRX0bCn90VbbLMepJ6292yJ2zuXeAsOd7xb6pCN8hOz04vVWI6NLKSDQUECZrzqG1bp9xWFM2iWOXc1B/DFmmXPWeYYI6wFTg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 27a4b3c0-8cec-4ebc-217a-08df5c2c4fc8
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:55:49.9317
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yGAsqwrEfMc3fZyOFQMzZFaU5qf9UwBt2H3rAaJ43tYkUMqUBMuhJ7j7Znak1lLal5jpQDFcc/YAap41socuag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4825
X-OriginatorOrg: intel.com

On 16/12/2026 20:07, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf/x86/intel/pt: pt_config_start() rollback leaves
>   RTIT_STATUS sticky bits
> --
> 
> commit 361b36cae3d44cd42a1333467bd8526e5adf940f
> Author: Adrian Hunter <adrian.hunter@intel.com>
> 
> perf/x86/intel/pt: Do not enable tracing for a stopped event
> 
> This commit checks in pt_config_start() whether an NMI stopped the event
> before tracing was enabled, disables tracing again and invalidates the
> cached output MSRs if so, and marks the event stopped when
> pt_buffer_reset_markers() fails in intel_pt_interrupt().
> 
>> diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
>> index 331d8ee12295d..51b96af3b52ac 100644
>> --- a/arch/x86/events/intel/pt.c
>> +++ b/arch/x86/events/intel/pt.c
> 
> [ ... ]
> 
>> @@ -425,10 +440,17 @@ static void pt_config_start(struct perf_event *event)
>>  		return;
>>  
>>  	ctl |= RTIT_CTL_TRACEEN;
>> -	if (READ_ONCE(pt->vmx_on))
>> +	if (READ_ONCE(pt->vmx_on)) {
>>  		perf_aux_output_flag(&pt->handle, PERF_AUX_FLAG_PARTIAL);
>> -	else
>> +	} else {
>>  		wrmsrq(MSR_IA32_RTIT_CTL, ctl);
>> +		/* An NMI may have stopped tracing before the wrmsr */
>> +		if (READ_ONCE(event->hw.state) & PERF_HES_STOPPED) {
>> +			ctl &= ~RTIT_CTL_TRACEEN;
>> +			wrmsrq(MSR_IA32_RTIT_CTL, ctl);
>> +			pt_invalidate_output_msrs(pt);
>> +		}
>> +	}
>>  
>>  	WRITE_ONCE(event->hw.aux_config, ctl);
>>  }
> > [Severity: Medium]
> Can this rollback path leave sticky RTIT_STATUS_STOPPED or
> RTIT_STATUS_ERROR bits set in MSR_IA32_RTIT_STATUS?

[...]

> Those stale status bits cause pt_event_start() with PERF_EF_RESUME to
> silently skip resuming tracing, and on single-entry ToPA CPUs the next
> pt_handle_status() falsely flags PERF_AUX_FLAG_TRUNCATED and advances the
> buffer region.

It can happen, but it is extremely unlikely and only costs trace data,
so I do not plan to change this patch.

AI Overview:

When pt_config_start() undoes a start because an NMI has stopped the
event, tracing has run for a few instructions.  If that happens to
fill the last of the free space in the buffer, the CPU sets the
Stopped status bit.  Nothing clears it before the event next starts,
so that start produces no trace, until the driver next processes the
status.

What matters for the importance:

 - It is not new.  Before this patch the same race left tracing
   running until the event was next stopped, so the bit was more
   likely to be set.  The patch reduces that to a few instructions.

 - It needs two coincidences: an NMI in a window of a few
   instructions, and an output position within a few tens of bytes of
   the end of the free space.

 - The result is lost trace only.  No memory is corrupted and nothing
   else is affected.

 - The one realistic way to get there is an NMI of a hardware event
   throttling the group.  There is a proposal to throttle a group from
   an irq_work instead:

   https://lore.kernel.org/all/20261215064712.2176-1-john3@mailbox.org/

   With that, this way is closed, because the code involved runs with
   interrupts disabled.

The bits could be cleared in the rollback, in a few lines, but that
code would practically never run and cannot realistically be tested.

AI Analysis:

Sequence:

  Full-trace PT group leader, multi-entry ToPA, a tracepoint sibling
  with aux_resume, and a hardware sampling sibling.

  __perf_event_overflow()                    tracepoint, IRQs off
    perf_event_aux_pause(pt_event, false)
      pt_event_start(event, PERF_EF_RESUME)
        pt_config_start()
          <NMI> hardware sibling throttles the group
            pt_event_stop(event, 0)
              pt_config_stop()               TraceEn is already 0
              hw.state |= PERF_HES_STOPPED
              pt_handle_status()             STATUS is clean
              perf_aux_output_end()
              hw.state |= PERF_HES_UPTODATE
          </NMI>
          wrmsr(RTIT_CTL, ctl)               TraceEn = 1
          PERF_HES_STOPPED is set, so:
          wrmsr(RTIT_CTL, ctl & ~TraceEn)    packets are flushed
                                             STOP region fills
                                             STATUS.Stopped = 1

  The paused output position must be within the size of that brief
  trace of the end of the STOP region.  The brief trace is a few
  packets, estimated at tens of bytes (not measured).

Why the bit is not cleared:

  - The event is PERF_HES_STOPPED | PERF_HES_UPTODATE, so
    pt_event_stop() returns before pt_handle_status().

  - pt_config() writes 0 to MSR_IA32_RTIT_STATUS only if
    event->hw.aux_config is 0, that is, on the first start of an
    event.

Effect:

  The next start sets TraceEn, but TriggerEn is set only if Stopped
  and Error are clear, so no packets are generated.  An aux resume is
  skipped as well, because pt_event_start() tests those bits.  The
  next pt_handle_status() clears the bit.  For a task event that is
  one scheduled-in period.  For a CPU-wide event it is until the next
  throttle or disable.  On single-entry ToPA, pt_handle_status() then
  also flags PERF_AUX_FLAG_TRUNCATED and advances the buffer.

Other ways to get there were checked and do not leave the bits set:

  - PT PMI that cannot restart tracing, after a ToPA stop: Stopped
    stays set until the PMI handler runs, and the resume path does not
    start tracing while it is set.  This is also the only way to the
    Error bit, which needs tracing enabled at the end of the STOP
    region with Stopped clear.

  - PT PMI that cannot restart tracing, after an INT-only entry: the
    output position is at the start of a region, at least 4K from the
    STOP boundary.

  - Snapshot mode: there are no STOP entries.

With the group throttle moved to an irq_work (v7 of the proposal, not
merged):

  - A hardware sibling that reaches the limit queues an irq_work,
    which stops the group in hardirq context.  From the NMI, only the
    sibling itself can be stopped.

  - Every non-NMI caller of pt_config_start() runs with interrupts
    disabled: the aux resume (irqsave guard in perf_event_aux_pause()),
    pt_event_start() from the PMU callbacks, pt_event_snapshot_aux()
    (local_irq_save() in perf_pmu_snapshot_aux()) and
    intel_pt_handle_vmx().  So the irq_work cannot run inside them.

  - A software sibling still throttles the group in its own overflow
    path.  That needs several overflows from one hit of the event.
    The clock events can do that, but from an hrtimer, in hardirq
    context.  No software event was found that both does that and
    runs in NMI context.

Possible fix, not planned:

  In the rollback, after TraceEn is cleared:

            status = rdmsrq(MSR_IA32_RTIT_STATUS);
            if (status & (RTIT_STATUS_ERROR | RTIT_STATUS_STOPPED))
                    wrmsrq(MSR_IA32_RTIT_STATUS, status &
                           ~(RTIT_STATUS_ERROR | RTIT_STATUS_STOPPED));

