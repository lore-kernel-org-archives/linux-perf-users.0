Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507377;
	b=rfB89pFjvQN+O5zQ0xYNrVG5krTexCL/9BviSphOzvh5FUJN5qs1mr3pTqT78kKMLaGd
	 Uj6cB5vjk6PVqJpINbsHE+juoVDOCsRi/Lio/E2j+dzmWpGKoYizxXekynuzfARssKTUb
	 KHBuaCldn3DhgNn7UJ54lstc5DoF10ODWdpc4WdqMh1HC3MANPu4/w+r6w8nGGNXNUJaf
	 FA/kmNXyyC2O4AyKzioJU3WHuZ/F+tBMYiHzH2OP0T+pVkX5Z/ES2E3L5NU7JURhZKMGd
	 aq1+CWyL3x0jWLTPH8rsUDTHSrQImpeDdflz8yGygzLNVfZjCw7idhrsumGrXNXhxCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507377;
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
	bh=Q/7OdohHDhPCzGmc3atEvLdIphxn3XwZwzgTeojyJ+Y=;
	b=29XdwbkPCJUeKr6bkAFyZnOPfP/erKQIXwoju8NlotbM+v4Xn8W/CCpwnh768y8iWafx
	 rlHo5dUVS4G0vFS7c/42Enzsz9hxBoloBYUFzLzGuwMVJxTuvW4U9/jC81W9cftTAmHmX
	 cF0Hr7Tk4c3KW7Axhz1d0ARA/tm6DJcTnQc/60P87sDnbamO4dvyQ6sJGOnHmvniDsRfg
	 SjQ0rDB2XSASdZUCIC3thnd21Crecm/jCCL5knAIv/9Qqj4dLM3+mLamd2VOP1uTyZy2E
	 gMwV/AkHw8bP8famiOXOaRldR4AC9jN7cGJ+w9Hp3SNjmOEzFL18Nt8tbShp6uya1uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SllQwfI6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23EF606A32C
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 11:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B23EF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SllQwfI6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797507377; x=1829043377;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=58h27jzddSYaCGuG1KQvTgTO1XKwGl1QMhNPcf9qemw=;
  b=SllQwfI6kjjDLdHct4i7gY2OFsn7bJUzPnD1F15uzs5+TgMh3F2fV9rM
   4r7K0et00XRDE0U5jQtGEPnrKKzNsLvb+utOs96gPSMpx6Ox8kez+vLBW
   HHvrkUTUGmBdhZsj5XJOjYMpEmXjOR2oCY2gJUeeRCakQ07nSUWMWZ+cN
   YZbwHhWy3HD16PW9hbjT4XnsqeJf+A/0DjKIrdMZcsgflZzdGGHvSjNTr
   wNPszi8Txw+/vWsb2clfCcv3jlXxtwI8h8+37SPxVsXcvrNV8Y4+zA/97
   a+Z7S8s1b0YRFv57rniExtyAI/+e676t8tE5ha1r/YKu9h7hlVU+esd3D
   g==;
X-CSE-ConnectionGUID: T2o2qzAeQXWF1DpMK/IDUQ==
X-CSE-MsgGUID: rHgfOOaEREeidZeTMkFkqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="1386987"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1386987"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 03:36:16 -0800
X-CSE-ConnectionGUID: DCtzAOUxR+aYn/MoJL+AzQ==
X-CSE-MsgGUID: Sf1JO3/DQYuNN5CPPolP2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19647900"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 03:36:16 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:36:15 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 03:36:15 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.12) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:36:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cVd07XAeXjF4lb6aMUz9MGXRO//D5wlm8AyA1wcBLr3mPsK82ltoHBJnVzf58np8+Hiyez9gofUj+jOL+U2OWSr2yZ/cGMB2NphUe2lfkGZcNSDcAB+bw66XYbONQws6qm+/QjB+Tz2NXt7p/tsD904R9ULWzbCJ2I4gSWpcX7xC+O/mHIxmeENFnCKr4MurjuXI2d4GhIW74uQYSsrNP0wlZNbdr9lLuLeYHbl7Ms5pHqXtB0TS9Xr5schjLNTaP0z4mVLrdvOK6z8Ql3yFn/pcoepJ8p9ks3iCjoiAWrN+Fb9rAjPNtNWb7eDYaVkQ9YaoLIboxGAzfhjBcpHoiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q/7OdohHDhPCzGmc3atEvLdIphxn3XwZwzgTeojyJ+Y=;
 b=NX/3HAVBgbg1Ct7LlFH/ViTSOoqYMnqMNSJ/Uqt+EAyfQWMn1oO1WB7wI2iKf6a9vE/hmiJxt0tNVZPNxUYM5yoqyoxAlk9IEbuonf+Aaqk+Cp/MeODqvDtFg9dCvvim9fXmXCmEI1smcf5dujn31cJIRdKy+4UwyrV5JOR411IXYYYyANKa/DYhXiTh/xqRm602nRWq5JQmObXZUUUVKH7oa3Xnhs7b4LuZb+tM0dFiq7iijOep8CMDaplxULpnBr2KiOrGoBw5Z9HttDpEruceNvxENQEXZ83vN+iyaAFc6z2DCldKpAHFiAFIVsXGVQ6NC8Jq2P2M0sekzxO/dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by CY5PR11MB6092.namprd11.prod.outlook.com (2603:10b6:930:2c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:36:11 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 11:36:09 +0000
Message-ID: <8467d7a6-4b39-4100-9120-447193cf2952@intel.com>
Date: Thu, 17 Dec 2026 13:36:05 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V2 05/14] perf/x86/intel/pt: Do not restore tracing after
 VMXOFF if it was stopped
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-perf-users@vger.kernel.org>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-6-adrian.hunter@intel.com>
 <sashiko-outbox-273620@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <sashiko-outbox-273620@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DB3PR06CA0018.eurprd06.prod.outlook.com (2603:10a6:8:1::20)
 To IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|CY5PR11MB6092:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e5caf34-8378-4b50-9d4b-08df5c31f1de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|261022105027099003|10067099003|261021135927099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261021121427099003|261028144727099003|261026121527099003|261009223027099003|261026140227099003|261022075727099003|6133799003|10086099003|11063799006|5023799004|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: 0cRkvY962zIwGEKytmwwI/Qzarbyxb/DdP3NTdwwqlXiWN08fBNrcBH4lVm9SG2cCV6gsuXDwwF5GqQ4NpiTI6fVh730/od/4PvIjekzPnhfanRYo5xkC3BdEF/9QoMaVaI2WkLRQw3SS+nRiR3JDnh6epa+RhHi/8i75y2VbsjKdIOVE5euF4PPJzkgsReY/EuVKxb6s58Oi9StI3qcHevfNN//CdCL3SEgX6OuA6ZBcqNm05c9hGvDEmrD6mOw7HE+PfkhmFwj5i+medIsZ1ev1xXz4Eei2QpZ9t+rnfl8YPXXED9CsPnujKqbjPZ5DVJR+LlD4ElcYqEJZ6EDofSfC4QZrx5PSvV7X1+62VHYLuMdXphekWMSrdYTFHz9lLHPBjwsCcbG4PKb18KqD/uv/mBj/SXwvbD+9f9z65b+SzqjcpLGDAxaGiLP6069Ntz9YD+zT5rYsqeXHUxgJ3rB4PC5IoXN8ZMeCSFQLLS87XYIPnlGS7YgSHbF6ryRd/Bm0NDp4oW3XMEh/osfi0bu5A2qxh1ld5eDKo0EdSp+JAZHJOXx1eZzoyfBblQE/L1SRXOenMFKfZTYY62y6w9LqmJ536eQx6n7dU/PsCCFFqjTm4SX6n7fXO+fzs9DNu8iN9DIW2YysZ1XG9BQoenK8JrqL8IcOl/59eMMMDw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(261022105027099003)(10067099003)(261021135927099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261009223027099003)(261026140227099003)(261022075727099003)(6133799003)(10086099003)(11063799006)(5023799004)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?akdESGtYS2Z4RnVNMHZ5TnFPblZJVXh4M2pad0hEa1pTd1plT3FtN2F2OUIw?=
 =?utf-8?B?emlGYi94SEQ5djdaNEZoRGEyR2dyZDBFK2w2a0VpZXBOV3lJQnVldENHMEdr?=
 =?utf-8?B?UU9ZRGNBdG5lZGdDeW1VdTBFQVhyUGV0YjRxQkY2N05OdFIrZnlxdXljUEpo?=
 =?utf-8?B?ZkdlTEZXK3FsV09RTWJ4TFhSSXJqNE1OTTUrVXFaR0pZK2FXT0FyaDlDUzVs?=
 =?utf-8?B?MWdHS0FYTHBEOWdTaVpwQzVhNjhUWGdYc3ZkMVEvVndUenQxdXRZWHRLcHdD?=
 =?utf-8?B?Y3FGUXkzakRacDdwKzhCaGhwWUVEb21LOTdVc3RYdkpEU1FlbG42SCtkdDZC?=
 =?utf-8?B?TS9abFRvM0JaWHQ2ai9CbXM4ZmRWMjdyZ0FaanNJSkFHanJmMlpnRTQ1cmh5?=
 =?utf-8?B?M2N1eEZibkY5eDlsbkJJSTQzNWw1MlBUbVpTRzRVRDR0VytjSHlZR1N6aWEy?=
 =?utf-8?B?N25ubFJQREpsbG8weVhSSXpOanF1eXZ3Q1pmYzczNzAwU2c1SlJDdWc4RlB2?=
 =?utf-8?B?QXpWSHpBak9md01RQ004ZGF2M0xPN2pzLzZPNFl1cXNnelFHMUtlNkNMc3pG?=
 =?utf-8?B?dWFhTDNqdHhFcjIvWG42NHZ1NjNFckhNZUFhTnZOZGF1UlZBVS9RTmlDWFhq?=
 =?utf-8?B?ZHBneFk4eHVNVnJHWkp6bnNnaUFtZnd6TU5RR0xEVUFyelMyZmlBSSszV0Fz?=
 =?utf-8?B?V3FZNDM5RkZFZE9GYzU2K250dTRONW9seU54NDNTbWZ2WEpSeVNjRWZvVWM5?=
 =?utf-8?B?YWtrMURERTlERWoyNUQ5K1VEaGM2Y1dnU2N6SlhvTzBwdEZtUWRQZE9GWGll?=
 =?utf-8?B?bzUxVmxoWmdqYk15MXllR3hmNm5EM3Fnd0tyanROdy9VZGNDWTREb0RBZEQz?=
 =?utf-8?B?Vkk1Z2p0Qm5ITCthNVF1V3hPV0g3bVBIdHFuYjdrMk5PWXh0YWR4WHRuOGg1?=
 =?utf-8?B?VE9NdThUbU5mMHROWngzYmxhaXp0Z3lYenNPb1BSWDNoYkY4Y2N0S3FsKy9u?=
 =?utf-8?B?Q3RhRjFiMDBCUElFMnYrWTNyQU0yVFl3OGNwczBwWExlbmJJenhLc25uQkcv?=
 =?utf-8?B?V2FWU29vYkpSckh3VkZLMnloR1FjaXFOTVhLZ28vdzNPYnhYMmFVZjZLRkdy?=
 =?utf-8?B?VjI2UXZSMUtJKzdVS29KanZXYXhOZWhSbTlHVDE0ZWtJQlZYUDdoOWpnU1hK?=
 =?utf-8?B?Wi9QMk0rcml5bUg4WGtTQ0FyTkhYTlVCVVkrbCs0c1dpOUxRMnZDenZXR3Jh?=
 =?utf-8?B?Tkd3c2ZBa3VpUk1IL1c5SzhNTS93YW5SNmxoMHRkTVByMUNjelJ4d0tKU2Ex?=
 =?utf-8?B?aExMRCtMNGFSQ0JpdGR4VEZPaHkySVNEakxZRm0yN0p3Y05iRVdLWmRpMW9y?=
 =?utf-8?B?b0I4T29xTUtkNXEweGlRcS93cXp5c3czbXVwaUMzbjFCc2ZobnhiVHNkR0Ni?=
 =?utf-8?B?Y01FUnEwb045Z29iMzMrZnphOTJlZ3VEWkUrdFVoYXNsYWI0M0tSUDE5dmg0?=
 =?utf-8?B?M3NXZ2tYcUdvRzZSTldvdlkwdDdLSENKMWxxTi80YVdpVlhLeTY1enpOZ3JF?=
 =?utf-8?B?cEJPNEdSaVBQeUZnVUR3MEV5bXhMeFpMdTVQckEyemhPN2licXYxQTk2MGR6?=
 =?utf-8?B?UlZ2UUdZS29pZEZJS29abTN6enEvbWF5MHlIekNhUmlDaisvMUQ0OWIrcnJG?=
 =?utf-8?B?K0t6QldvY2NJS2s2RG80TGNKSlhoWURoTjNGaFRGWkFRV2lZL3FWRzlabzFU?=
 =?utf-8?B?V3VXSVBoZUpRczBLTkVsRkpKRlU0NWlKRlBHdCtzOU9RQzExdDd2Q2dlcnhB?=
 =?utf-8?B?NFJYTWM5c21KSnNpZ29mWHBDSHFKVmlnVHFaQ1dnMnJZK0V2M3NBRzNIQkdN?=
 =?utf-8?B?QjUzVXhTZVI2NisvRHJkTWkveFZiSHNJUHVmbDh5Sy9JdEZJT21EWk1xdmFa?=
 =?utf-8?B?eGhqbitmaWFOaEFGTVVpaGtsYjFFWVVudFQweVZKaGlTL0x3bHVLTnJDVnNH?=
 =?utf-8?B?UkJ3MDdPSHkrTzAwcWtQWldEd0ZEeWx6R1RmdVJVNjdZZWYzRXZNdHFaZE83?=
 =?utf-8?B?YTd5TVFwb0MvZ05Vdm54ZDFueGxQWWx5R3ZnV1A4dzVZVHhEa1hKMTc5MDh4?=
 =?utf-8?B?ZXdOeURjTHIxeldNTnYxUGxQZytsdlc5L2V3Um1OSmdjblltU3VkZW9tTFBS?=
 =?utf-8?B?cVZRYVFKY3gyL202SUl0UmFWV1RKTVdKVEdsU1dLSG1tTDFUVlhZWlk0TlZH?=
 =?utf-8?B?SkJ5L0FRaGdUeGFpOGc1bDE1MFNUYUJBMkRCUDBPaEZhSW5VY3pGa0xDc3lM?=
 =?utf-8?B?UVBjeW1NU2M2eUdqYjRkZklxYUVnbWtpbVdaaGdWQXJiNGtJZUdGUTBYTTAz?=
 =?utf-8?Q?pduMuXU4OUzv4wCM=3D?=
X-Exchange-RoutingPolicyChecked: NEXpkY4auAjJ7WF3DgRQcvhg89EFodL0YvDLWuKi7RRFN6MWHHkWZsUuhydMbOhLTvpu2Fox9+brTAm64U4F6S34aLHy0F3MNojE2aI+fC6wPRY4xq18hiE3z3pbpbypMxuh7j+gtlhd2zh1maJZy274+M6Ejm3Ne1lpPsU9X+8crg8t4BrDg6+UJyJAIdLyxMrEs0MZrK/sihfEzRiN9ztzTok0PIw9udLmeaQXkexgUyt48sEZh0Y5Z6RLvlUqhTOvxi0NZtj2/XnV3vuWjngQPq1hcoBDbkN5K7yBfTucwx+eaS69Mo4fJ8CX30Tb7UFwkPh931vTc2O15EIy4w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e5caf34-8378-4b50-9d4b-08df5c31f1de
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:36:09.3630
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WrNKzZfiXz8w81hvhVLRHHDBtm0Rh+pTkAlQXarNThvkM3JKjvogtBVWEoaIMhASi/vbKKKMx1SwiF3kNd0zzw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6092
X-OriginatorOrg: intel.com

On 16/12/2026 19:57, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] perf/x86/intel/pt: rollback in intel_pt_handle_vmx() races
>   with aux_resume
> - [Medium] perf/x86/intel/pt: intel_pt_handle_vmx() rollback leaves
>   RTIT_STATUS dirty
> - [Low] perf/x86/intel/pt: missing Fixes tag for ee368428aac9
> - [Low] perf/x86/intel/pt: double read of aux_config in
>   intel_pt_handle_vmx()
> --
> 
> commit c228a0156467272a6ef62641b4d3aacbf6365638
> Author: Adrian Hunter <adrian.hunter@intel.com>
> 
>> perf/x86/intel/pt: Do not restore tracing after VMXOFF if it was stopped
>>
>> On CPUs that do not support Intel PT in VMX operation, VMXON turns
>> tracing off.  After VMXOFF, intel_pt_handle_vmx() turns it back on,
>> whenever an AUX transaction is open, by writing the event's control
>> value, event->hw.aux_config, to IA32_RTIT_CTL.  But that can turn
>> tracing on when it should stay off:
>>
>>   - aux_config is not the only thing that decides whether tracing
>>     should be on.  Its trace enable bit can still be set while the
>>     event is paused, for example because it was opened with
>>     aux_start_paused, or stopped, for example by a throttle that raced
>>     with tracing being started.
>>
>>   - An NMI can stop or pause the event after intel_pt_handle_vmx() has
>>     read aux_config but before it has written it.
>>
>> So turn tracing back on only if aux_config has it enabled and the event
>> is neither stopped nor paused.  After turning it on, check again, and
>> turn it off if an NMI has stopped or paused the event in the meantime.
>> Tracing can then run only briefly, for a few instructions plus any NMI
>> that arrives in between.  As with the similar check in
>> pt_config_start(), that brief tracing can leave the cached output
>> position out of date, so invalidate it in the same way.
>>
>> Also read pt->handle.event with READ_ONCE(), because an NMI can clear
>> it.
>>
>> Fixes: 08c7454ceb94 ("perf/x86/intel/pt: Add support for pause / resume")
>> Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
>> Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
>> Cc: stable@vger.kernel.org
> > [Severity: Low]
> Should this also include:
>
>   Fixes: ee368428aac9 ("perf/x86/intel/pt: Handle VMX better")
>
> That commit introduced both the plain pt->handle.event load and the
> unconditional MSR_IA32_RTIT_CTL write in intel_pt_handle_vmx().  Even
> before pause/resume and group throttling, a PT PMI that failed to restart
> in intel_pt_interrupt() could race with intel_pt_handle_vmx(0) and have
> tracing re-enabled after the AUX transaction had ended.

That is technically true, but that older race is practically
unreachable and the patch could not be backported that far as it is,
so I will not add the tag.

AI Overview:

The problems described in the commit message come from the two commits
already tagged: an event can be paused, or stopped by a group
throttle, while its control value still has tracing enabled.

Before those commits there was only a window of two or three
instructions in intel_pt_handle_vmx(0), and only a PT PMI could hit
it.  No PT PMI is expected there, because tracing has been off since
VMXON.

A Fixes tag for a 2017 commit would also ask for the patch in every
longterm kernel.  It does not apply there: it uses fields that were
added in 2024, and a helper added by patch 4 of this series.

AI Analysis:

The code added by ee368428aac9:

            event = pt->handle.event;
            ...
            /* Turn PTs back on */
            if (!on && event)
                    wrmsrl(MSR_IA32_RTIT_CTL, event->hw.config);

The exposure at that time:

  - pt_config_stop() always cleared TraceEn in event->hw.config, so a
    stopped event was written back with TraceEn clear.  The only
    window was an NMI between the load of hw.config and the WRMSR.

  - The only NMI that could stop the event then was the PT PMI, in
    intel_pt_interrupt(), and only if it failed to restart tracing.
    If it restarted tracing, the stale write had the same value.

  - After VMXOFF, tracing has been off since VMXON, so a PT PMI in
    that window would have to be left over from before the VMX
    session.  The other caller is the path where VMXON faults, which
    is a WARN path.

What the two tagged commits added:

  - 08c7454ceb94 (pause / resume): aux_config can have TraceEn set
    while the event is paused, and an NMI can pause the event.

  - 9734e25fbf5a (group throttle): an NMI can stop the event without
    the PT PMI being involved.

  With those, tracing can be turned back on wrongly without any NMI
  in the window, which is what the patch is for.

Backporting further than the tagged commits:

  - hw.aux_paused was added by 18d92bb57c39 and hw.aux_config by
    52c3fb1a0f82, both in 2024.

  - pt_invalidate_output_msrs() is added by patch 4, which is tagged
    for the same two commits.


>> diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
>> index 51b96af3b52ac..a2386f62fabca 100644
>> --- a/arch/x86/events/intel/pt.c
>> +++ b/arch/x86/events/intel/pt.c
>> @@ -1590,6 +1590,13 @@ void intel_pt_interrupt(void)
>>  	}
>>  }
>>  
>> +static bool pt_event_should_trace(struct perf_event *event)
>> +{
>> +	return (READ_ONCE(event->hw.aux_config) & RTIT_CTL_TRACEEN) &&
>> +	       !(READ_ONCE(event->hw.state) & PERF_HES_STOPPED) &&
>> +	       !READ_ONCE(event->hw.aux_paused);
>> +}
>> +
>>  void intel_pt_handle_vmx(int on)
>>  {
>>  	struct pt *pt = this_cpu_ptr(&pt_ctx);
> 
> [ ... ]
> 
>>  	/* Turn PTs back on */
>> -	if (!on && event)
>> -		wrmsrq(MSR_IA32_RTIT_CTL, event->hw.aux_config);
>> +	if (!on && event && pt_event_should_trace(event)) {
>> +		u64 ctl = READ_ONCE(event->hw.aux_config);
>> +
>> +		wrmsrq(MSR_IA32_RTIT_CTL, ctl);
> > [Severity: Low]
> Can reading event->hw.aux_config twice allow intel_pt_handle_vmx(0) to
> disable a resumed event?

[...]

> Because the second NMI cleared aux_paused and restored RTIT_CTL_TRACEEN in
> event->hw.aux_config, the follow-up pt_event_should_trace() check passes
> while hardware tracing stays off, silently dropping trace until the event
> is restarted.  Reading aux_config once and validating that same value
> avoids writing a stale value with TraceEn cleared.

It is possible, but extremely unlikely and only costs trace data, so
it does not justify a new version by itself.  If there is another
version, I will write the value with TraceEn set, which avoids it.

AI Overview:

intel_pt_handle_vmx(0) reads the event's control value twice: once to
decide whether to turn tracing back on, and once to get the value to
write.  If one NMI pauses the event between the two reads, and a
second NMI resumes it just before the write, the value written has
tracing disabled, although the event is no longer paused.

What matters for the importance:

 - It needs two NMIs in two adjacent windows of a few instructions
   each.

 - It needs a CPU that does not support Intel PT in VMX operation,
   such as Broadwell, and hardware events that both pause and resume
   the trace from NMI context.

 - The result is lost trace only, until the event is next stopped and
   started, or paused and resumed.  Nothing else is affected.

AI Analysis:

Sequence, as in the review, checked against the code:

  intel_pt_handle_vmx(0)
    WRITE_ONCE(pt->vmx_on, 0)
    pt_event_should_trace(event)           true
    <NMI> aux pause
      aux_paused = 1
      pt_config_stop()                     aux_config TraceEn = 0
    </NMI>
    ctl = READ_ONCE(event->hw.aux_config)  TraceEn = 0
    <NMI> aux resume
      aux_paused = 0
      pt_config_start()                    TraceEn = 1, in the MSR
                                           and in aux_config
    </NMI>
    wrmsrq(MSR_IA32_RTIT_CTL, ctl)         TraceEn = 0 in the MSR
    pt_event_should_trace(event)           true, so no rollback

End state:

  aux_config has TraceEn set and IA32_RTIT_CTL has it clear.  That
  state is harmless apart from the missing trace: the next
  pt_config_stop() writes TraceEn = 0 again, and the next
  pt_config_start() sets it.

Fix, if there is another version:

            wrmsrq(MSR_IA32_RTIT_CTL, ctl | RTIT_CTL_TRACEEN);

  By then pt_event_should_trace() has decided that tracing should be
  on, so the value is written with TraceEn set, as pt_config_start()
  does.

  - In the sequence above, the write then matches what the resume NMI
    left, and the check after it passes correctly.

  - If only the pause NMI happens, tracing runs briefly and the
    existing check after the write turns it off again.  That is what
    already happens for an NMI between the second read and the write.


> 
>> +		/* An NMI may have stopped or paused tracing before the wrmsr */
>> +		if (!pt_event_should_trace(event)) {
>> +			wrmsrq(MSR_IA32_RTIT_CTL, ctl & ~RTIT_CTL_TRACEEN);
> > [Severity: Medium]
> Can the rollback path race with aux_resume and permanently disable tracing?

[...]

> Because RTIT_STATUS_TRIGGEREN is already set by the first wrmsrq(),
> pt_event_start(PERF_EF_RESUME) skips pt_config_start() and leaves
> RTIT_CTL_TRACEEN clear in aux_config, so the rollback turns tracing off.
> The same happens if an aux_resume NMI arrives between the post-check and
> the rollback wrmsrq().  With aux_paused cleared to 0, later aux_resume
> triggers become no-ops in __perf_event_aux_pause() and tracing stays off.

It is possible, but extremely unlikely and only costs trace data, and
there is no simple fix, so I do not plan to change this.

AI Overview:

While intel_pt_handle_vmx(0) is turning tracing back on, the event can
be paused and then resumed again.  If the pause lands just before
tracing is turned on, and the resume just after, the resume sees
tracing already running and does nothing.  intel_pt_handle_vmx() then
sees the pause and turns tracing off.  The event is left not paused,
with tracing off.

What matters for the importance:

 - intel_pt_handle_vmx(0) runs once per CPU when virtualization is
   disabled, for example when the last VM goes away or the CPU goes
   offline.  It does not run on every VM exit.

 - It needs a CPU that does not support Intel PT in VMX operation,
   such as Broadwell.

 - It needs a pause from NMI context in a window of a few
   instructions, and then a resume within the next few instructions.

 - The result is lost trace only.  Tracing comes back at the next
   pause and resume, or when the event is next scheduled.  It is not
   permanent, and nothing else is affected.

A proper fix would restructure how intel_pt_handle_vmx(0) restores
tracing, which is more than this case justifies.

AI Analysis:

Sequence, as in the review, checked against the code:

  intel_pt_handle_vmx(0)
    pt_event_should_trace(event)           true
    ctl = READ_ONCE(event->hw.aux_config)  TraceEn = 1
    <NMI> aux pause
      aux_paused = 1
      pt_config_stop()                     aux_config TraceEn = 0
    </NMI>
    wrmsrq(MSR_IA32_RTIT_CTL, ctl)         TraceEn = 1, TriggerEn = 1
    aux resume
      aux_paused = 0
      pt_event_start(event, PERF_EF_RESUME)
        STATUS.TriggerEn is set            pt_config_start() skipped
    pt_event_should_trace(event)           false, aux_config TraceEn = 0
    wrmsrq(MSR_IA32_RTIT_CTL, ctl & ~RTIT_CTL_TRACEEN)

  The resume is either a second NMI, or a msr:write_msr tracepoint
  event in the group with aux_resume, because wrmsrq() calls
  do_trace_write_msr() after the write.  The same end state results
  from a resume NMI between the check and the last write.

End state:

  aux_paused is 0, PERF_HES_STOPPED is clear, and TraceEn is clear in
  both IA32_RTIT_CTL and aux_config.  A later resume does nothing,
  because __perf_event_aux_pause() acts only if aux_paused is set.

Recovery:

  - The next pause sets aux_paused, and the resume after it calls
    pt_config_start(), which sets TraceEn.

  - pt_event_stop() and pt_event_start(), when the event is scheduled
    out and in, also set it.

When intel_pt_handle_vmx(0) runs:

  It is called from x86_vmx_disable_virtualization_cpu(), after
  VMXOFF, when virtualization is disabled on a CPU.  It returns
  immediately if pt_pmu.vmx is set.

Why there is no simple fix:

  - pause_allowed and resume_allowed are both set while
    intel_pt_handle_vmx(0) runs, so both can act between its steps.

  - The pattern that copes with that is the one in
    pt_event_snapshot_aux(): clear pause_allowed and resume_allowed,
    then restart with pt_config_start(), allowing resume before it
    and pause after it.  That replaces the restore code, and patches
    6 and 9 change how those flags are used.

  - Leaving aux_config out of the check after the write avoids this
    sequence, but leaves TraceEn set in IA32_RTIT_CTL and clear in
    aux_config, which is worse.


>> +			pt_invalidate_output_msrs(pt);
>> +		}
>> +	}
> > [Severity: Medium]
> Does the rollback leave stale RTIT_STATUS_STOPPED or RTIT_STATUS_ERROR bits
> in MSR_IA32_RTIT_STATUS?

[...]

> Stale STOPPED or ERROR bits therefore persist
> across restarts, suppressing packet generation, preventing PERF_EF_RESUME
> from restarting tracing, and triggering spurious PERF_AUX_FLAG_TRUNCATED
> flags on the next pt_handle_status().

This is the same as the issue raised for the rollback in patch 4, and
even less likely here, so the answer is the same: I do not plan to
change this.

AI Overview:

As in patch 4, when tracing is turned on and straight off again, it
has run for a few instructions.  If that happens to fill the last few
bytes before a STOP marker, the CPU sets the Stopped status bit, and
no trace is produced until the driver next processes the status.

What matters for the importance:

 - It needs everything described for patch 4: an NMI in a window of a
   few instructions, and an output position within a few tens of
   bytes of the STOP marker.

 - In addition, it can only happen in intel_pt_handle_vmx(0).  That
   runs once per CPU when virtualization is disabled, not on every VM
   exit, and only does anything on a CPU that does not support
   Intel PT in VMX operation, such as Broadwell.

 - The result is lost trace only.  Nothing else is affected.

AI Analysis:

Differences from the patch 4 case:

  - The check after the write in intel_pt_handle_vmx(0) also catches
    a pause, not only a stop.  So besides a throttle NMI, a pause from
    NMI context between the load of aux_config and the WRMSR also
    leads to the brief trace.  That case does not go away if the
    group throttle moves to an irq_work.

  - After a pause, the event is left paused with Stopped set.  The
    next aux resume is skipped, because pt_event_start() tests
    RTIT_STATUS_STOPPED.  Tracing stays off until the event is next
    stopped with an update, when pt_handle_status() clears the bit.

  - On CPUs with single-entry ToPA, every region has STOP set in
    full-trace mode, as the review says.  On those CPUs the buffer is
    one contiguous region (PERF_PMU_CAP_AUX_NO_SG), so the STOP
    boundary is the end of the buffer, and the output position must be
    within the size of the brief trace of it.

  - The Error bit is not expected.  It needs tracing to be enabled at
    the end of a STOP region with Stopped clear, which only follows a
    PT PMI.  No PT PMI is expected here, because tracing has been off
    since VMXON.

Otherwise the analysis in the reply to patch 4 applies: why the bit is
not cleared, what it does to the next start, and the possible fix of
clearing RTIT_STATUS_ERROR and RTIT_STATUS_STOPPED after the rollback
write.
