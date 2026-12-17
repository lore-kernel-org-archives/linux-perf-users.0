Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797508429;
	b=0Ncx52V/fZB0GJjMARmjdo3CjuNhg/MMLn4FnhOeZp5uDSTsRm9ZzT+4QkyqTAYtE6LI
	 y+W2vsuOFXTh2qSeIjHSb1W3QACmSFhp/C13x5WeDcCb9tuJfH+pGD+k9YsoegHo6Xw8r
	 N3XFkswDWCdEH2zpmtmiRyq/DwZOtLRt1+wZl5VFOOHqOsx8PIxgjiUrplrdn4+Lt9QpF
	 noY0Tip1fEcfge3zKiZe/J/Nxw5w8y/jLL1xNzbKUd21w0TRodObYgJh/kp3YLi71N4vg
	 8UmRyQ0M4RRUujk6hWyBYXiN3ER99Qt/CG9fQ27o81teDqGI9vUk1/vZbhnepgpoFMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508429;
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
	bh=5V2k+XrtdBcNwBfuPRtmS2sURpMC4iKiS90DUSQpJwg=;
	b=Ei+WeFjLUaeBP9SJ/dqX2gzrwkiVNwYEmJKs44oyprs8mncSy00LIhA3WWzvZ4jMEqrl
	 GRbTZGKCVV8M049QCaUXBO6VNfBDuhCA8ERWxtJWuhyxOgH8/A5+AQlGxU0OU7oWigDUx
	 2Dw1kvF46SqKzRYWRqU5I9ic96Ky8cvX/2WEiGYsqycrKQcVKxM2EUvm5sBkouAzKJmpt
	 jFkvVgKEvqKqKeUEDIymrD6dgp9PSiNDavCrdRBabY2yX88xvgzOPniDIaZaw9NCju1Iz
	 /Aj2t4k2IsKmhSpGe69yhGkFuIxFpn5Ji7ZMcQPxAI1UUq4jmJwr3KBUxiDWRG3cHjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KpjqkNzv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A3A606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 11:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KpjqkNzv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797508429; x=1829044429;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=WgrNWoE05rBnlgSMnO2GzqJ48wmXZhX+NcUaCMtwIXc=;
  b=KpjqkNzv6YgDZbzd1JgQm1rx83yqf5Irx61q4iRoNxmNXatn5A2xoGJU
   wA/ifFX/2P0k2efAf9advhX1dCco/KjtQ07Qv9zh2j/P7A3ue1B7aL/B5
   8dG6hShdKjxCwHpAvhJuUCjMdVoN2vTSqcd5a3lwv4hj1t/Q+fC70v51j
   d/2Lv19YsTK+Wv3Hkm+mEkofzDuGuotj78AWNhXoQFBHh4INCCHjQiuQ9
   HNz0xMUemPqcpT4ornn/8dDRStKDIXL4oodkmu06f7fw4M4LncROxB+Nk
   hV+yjdhgXkRgwDdwAxyZohJU5D8Qk0dVUWbXaw6eWFSnKdLv+9MMccu0k
   w==;
X-CSE-ConnectionGUID: 2UdeGphySZuvuO1wdYUY4Q==
X-CSE-MsgGUID: llQUnMGtSqCY6L+8lr+mOw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="1388195"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1388195"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 03:53:22 -0800
X-CSE-ConnectionGUID: hv0vCQCVTiCBiqZycRNSXg==
X-CSE-MsgGUID: nun+BAjER9ayZn22qyFdJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19651278"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 03:53:21 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:53:21 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 03:53:21 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.45) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:53:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fu801ST9r9VmhgmFh2k/GlRzIOUwJVJcEQl4GiLFnxALcIpcOPI8iLIGHLhvvCHSzDH40BNF8smOvQDSDO2N48x/m25X/s7eo0UWV9tASL4NzSNN7nTPFZzHzMT/S9N0f2DqwLb2sHXdIIJ9o9vZeEY0QoWQh5qEDXL0wkT4K+3X+CgIFinTiQihx7CRuf6G72E+BAJ5fV1CYhfEEBQnu4l95sh7o8B/dAArvAg5XiNjhEIRv8dljuPO1KLOpWfC/FrphHRYMYsxM41l7cnD7dA2zE1zqZ1x6VR0fvrA1e7OGOVDiqGv4NmVXNwl5qmn+1cFMEv6B4e+noZ8SQe5tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5V2k+XrtdBcNwBfuPRtmS2sURpMC4iKiS90DUSQpJwg=;
 b=U51dGndEszoxaMARcNuGiwzUjujaAb4j3j/Fpx+WtiRwch4+W0N//lz6BfDaznGDa31COgKqtklEU1cEbgkSGPumCyln+KqbKV3outzxMwRRljR1QYpQFGsPHuMZFme7tjBxaMLE5xIjUDZuGhqwPzXB8qKCoUnfeS5XCpUfi8a7wKFPrB+BzdXR8RQLa2Xu9RfkDsefMVUebBjnfwrFGmljaP+0EuhRXnuVVmnDct0/5f17WC3zhbgZ4AbeHwJdX99egb17FGNHSGRU2ix4CDHoFX6DxKRPT7j2+yquKcJwXRY3c1Nps9BAkTGxP+7Iq0l4VKQdX5uyqvn33bSEwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by DM3PPF291EF9BF1.namprd11.prod.outlook.com (2603:10b6:f:fc00::f15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:53:15 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 11:53:14 +0000
Message-ID: <9967f1e9-a3fc-4560-be7c-42780d0a498a@intel.com>
Date: Thu, 17 Dec 2026 13:53:11 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V2 09/14] perf/x86/intel/pt: Fix AUX sample NMI racing
 with event start and stop
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-perf-users@vger.kernel.org>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-10-adrian.hunter@intel.com>
 <sashiko-outbox-273625@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <sashiko-outbox-273625@kernel.org>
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|DM3PPF291EF9BF1:EE_
X-MS-Office365-Filtering-Correlation-Id: c85b6422-d678-440a-4c11-08df5c34551a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|4143699003|5023799004|11063799006|10063799003|261009223027099003|3023799007|18002099003|22082099003|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: xQy8WQoKOe9F1cuBKFA1coPvsP+NJpaqMCLtumCkcN+Y1/eBya9HsyQm2oq+oT4rv0RDc1gXLG0b/BpR5n1zl+HeNRxYFuab9WMmSOGTKfkDE79hgFsLy+VGTIvUXhcl0V+hsm9DgIcLyW6D9q478MqrKExeAT+KkE32IiXlia32CVfEjUJ52tc1UjuYugvdYZng5J67U43cTZjT8X6GmsY5XXjShYG9//7ddn0YCUcn1B/0ja2aKU1oJnce6mNmxIle3IFnb0ShLq21w6orctHaLvPVhv+GU6VeqfO6ba9Se1sYBbgY2+uiKm7Icm0YNKeUMP7wsiSKy44KD+JxRCVfi/BOF5RvaDDjB0iQHfkp3feiUxTGriF5I/RqLMp0tZGb89LvdL3O8YxVfy9akMWbVMpNSxuIESHDps/IuyE4URrZ/kPFoQiFBxOwWJPVdsf+MZ80Pm5RtshxEyKgsn0XFFPzyH/c7MFfZF/Ejoz38IdBcZhhl5hpzi+9PKjUJvkg5zfpRbuN7UsdsvYpiD3A/eBIUb+XzDAatumEGO7iFS64CYb1pZdpVP1R2Gb9jYIEJnBV0/vwByE9D7ktr9Ff+qt8GbWicncuQAZtjLEaxNhRu1ON5lzrz7Anxv3W+yq4TNDYC2rITL/qRlTBHc6qgNQGg9Ss219gtY33gWY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(4143699003)(5023799004)(11063799006)(10063799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eXVlYjN1eFJ5ZUQ5My9UbGZtWU90RllwYnQyUDNKR3E3eW5NRTRLL1FMc09y?=
 =?utf-8?B?a205SVVkL0dycDBKaFFGbUs2b1dzNlBuMXJBRmViTFRKRHBXdHVuN3pMUFNK?=
 =?utf-8?B?cGpKdi9PcEUxU1pvbmNhTEpGOGlLV1RmVU4vSWZ4V3BNZWFKOUwrbXppZmpX?=
 =?utf-8?B?SU5rQjZVL3ZWOUNNN0FLaU9TSG84V0ZUOVNVcEV3L0NBMHc4K094TkFMakIx?=
 =?utf-8?B?Q3VUM25iV1h0SDhYT2VoUmt0ZXVMYVpaY3dOUTJnZ1FQa2xvU0drUVc5aEl5?=
 =?utf-8?B?R1U3WnNqbFZTRU9FVkpyVUcvZjgzWXArRzNadG9qbGkzbi91L3ZzVkx2SzNl?=
 =?utf-8?B?dE5kSDNiN1NPazdBMVhnZDZ5N3ZveUN0ZkhTRXJyVktOYkZDcE1sVFc4Z0J2?=
 =?utf-8?B?ZEkrbGZ6b1l2bHBQTGJuV3d4NjJhcjJKRDUvQUtORDVaWVZUOUxJeVpYSjNa?=
 =?utf-8?B?YjExQnlsZldnODhPMjdMUU1kSFozNjgxZSsyZkFHdEdQa1gzWGhTc0dJa0VP?=
 =?utf-8?B?SUhtdlNmOE5LMWZCeGdONzEvY3orY3VtdDlPSDhZWnNEYVRsWVFMUU1xc01v?=
 =?utf-8?B?UElXamVhWVp5U0hYYXJGTzBmaUpzZTVzdXVtcDBRWEVVYml4SkF5M3AzcVYw?=
 =?utf-8?B?Y3Z0Tmx1aFVkR1ZsZEJ2UTExZ25EUjRlYVM2eTZ3TzE0UTBIakJuVG5KQWxU?=
 =?utf-8?B?Zy8vWlZRU3dNTDB1TjhTZG5wdS9mbzFDMURTWlFLMXh6TGlyY2lZZWxjR2FY?=
 =?utf-8?B?NGE0Y09HSkxwbTVyTFBSWUZaRlpWcjIyRitEZGpYaTY3MTIxZHNvb0pHRGlF?=
 =?utf-8?B?OS9DcGM4WVBDUWtKaXN0c3RPenpMdmdNb2lGOW1meTRkV2FqaDhNcVEzR0s3?=
 =?utf-8?B?Q1JIblljRExxME9hU1YxZzlNUkZRUlNHUGw1Q1lSaWZuaWovZGpieXMrRy81?=
 =?utf-8?B?MURLOXlmZkdtZkgzRmQxMjZKODNVMUFxRXZIUjhrWTRKWnFpQWZQeXIxaFJu?=
 =?utf-8?B?OGpKR2lMZ28yVmh1eC9RaEdjQnN6RzVheDl3N0xDOGlkUnNYWTNYTnFwL01m?=
 =?utf-8?B?MmhNdUJLNzhNeTNKUWlyT3dJLytSOWM5czQ5Z3JjaGlLQVhaWmt2QVZpamJv?=
 =?utf-8?B?dVZpamFQbmdIUVdjR3pjd2dNT240eFpxTVp0a0M3aElkTDQySEtQeDUwbDYz?=
 =?utf-8?B?eEhIblpuUVN2ekZNZ3pDZlpNWU53NkVTaXBBYlFIbS9Zeit2TzBzcG5VMXZt?=
 =?utf-8?B?bllZYkF0T1dBb1hsVS9qVTFvL01wZFJ4VkZEZlNKOWtkZ2ZsbXhkTVU0U3ZU?=
 =?utf-8?B?UENUaFJtdk1KSi9qS3hrYVdtUkNURngzTENDTGc1cVEySEEwejY1bEVwZ2Zh?=
 =?utf-8?B?emE0dXBySkE1TUhwTmtBTzYzdGZnemFZdThYdTA2NnZ1dldpbE40NlpKd2dF?=
 =?utf-8?B?QncwbUhVUjFFNlJEdFhqYTlUY21xQVpKTmtpNlBwcnV0WEV5Qm55OHd3cjUx?=
 =?utf-8?B?a3NQNkFVUGhLSVcybkRFWUt2Mkd0eFRZY25lWFJoVHErOUk1eXk4N3JTSmZt?=
 =?utf-8?B?Zy9OZDYzTVhCN1o4SVU1SElBdHFGMSt1VWZlRVR3WWRLVHhvbzk5TnZRT01p?=
 =?utf-8?B?b3JiTEJ1ZENGL3c3R3Y2NGhwSERhcDVDd0dEM1IxUE5STXNXQlhRVTZ3MCtp?=
 =?utf-8?B?SmNhR0FJR2ZCdWVtblFvYWFNYitLWkpEbmhMVko5b0JDVVI1dTN2ZlBQZXRM?=
 =?utf-8?B?SEZUOVJUSTI0LzdmWm00ZHlhYzZFWm4rRFZYOWdaY1JBRlpibEQxWnFvTE9i?=
 =?utf-8?B?RlpNQkdlL2FFeURtanFCbzdJcVNqenluR2VBMHA2am5kZ2ZJc1VDRk95MWVD?=
 =?utf-8?B?N240VE8vSytzVUpJcjBaTERNcTBGWmN3WVV0eXkrVTB0dHlMSHBrdDJkaEdo?=
 =?utf-8?B?bTgxMkdMNzJlQ0hpUm9UcGdieXQ4djQrQ0Jud3JVYmV5MDc0SjU5TnBTS1ZN?=
 =?utf-8?B?Yy9CNCt1Mmk5cGQyL2ZHUExCQVExN1g2ZU9pQnFKWVE1SzI0bkxXZkJDQlRS?=
 =?utf-8?B?eDR5d2x2UnZTckI5SU5OMm0yTk1CM25ISWlLdjd5WE1xZ00xTzdVNnF2c2Vq?=
 =?utf-8?B?SHdqbjRGek5JU0UyN21tQnNmR0Z2UDN3d2tFdGdFWUhqUXBVRUhXYTJJTlAr?=
 =?utf-8?B?RDBIU0czTWcrbEYvbzIyVlNUWCtiYllsZGkwZDJzWFhKdHZZNUlYTmpHU0s4?=
 =?utf-8?B?Y1laZ0w4RTd2anY0anlyQ2kvZWVYZy91eXNDN2htaVF5WHY0c2RpWjE4bFN6?=
 =?utf-8?B?SnptcVhzUmJFb09JbTlybjdYZyt0N1dQcm1VK0NnKytXTVhVS09NTnFrUzdX?=
 =?utf-8?Q?kd2BXEpQxbyJD5CU=3D?=
X-Exchange-RoutingPolicyChecked: iNvduxpDWrRgE3uzn5CWv/c1mJTAH/Odl8fgRHDZ8KDSlupHsFgCnsHcf/k7vRO0jQvMMQLcr44D4q5rccpEKB3oQPb3GGz0G+tkSbmBN57cfpGH59GQUnsAQ6HlAJU+2Cz/AE5p1AT1U967BtG4IxBtZOeVFx3E4RM5hk9EIjRV//fZnsU3y4+9FEqb2fxnjexZVU3DTFO5N0AsyYyA1G1nr6wTX4TMmQM1ixAV4xLOOW/eTKufpv25rhQynIZm5A8Puj3JODByNT3uNrcoCbFCwZi3kPR4lcY0dnpMpR5o/1+vCUSMXJiV87PhEIuclaVV62gUy9GJoiEMKi5AxQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: c85b6422-d678-440a-4c11-08df5c34551a
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:53:14.8026
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LpdZyO1rPHIjn2hKynv5bFAU5jDySsuqu2f+5jKNOAtLjnJ8nOJ8njxiMZ7GKkP3b5k0+bbdeNpxabq4zZB4Cg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF291EF9BF1
X-OriginatorOrg: intel.com

On 16/12/2026 19:59, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf/x86/intel/pt: snapshot_allowed window in
>   pt_event_start() races with NMI
> --
> 
> commit 32175cabc370a15c46ef3c23ba8e391fb7287ff6
> Author: Adrian Hunter <adrian.hunter@intel.com>
> 
> perf/x86/intel/pt: Fix AUX sample NMI racing with event start and stop
> 
> This commit adds a per-CPU snapshot_allowed flag to prevent
> pt_event_snapshot_aux() from reading output MSRs or updating data_size
> while pt_event_start() or pt_event_stop() is modifying the same state.
> 
>> diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
>> index ca7d88308dd75..6db104fdd8888 100644
>> --- a/arch/x86/events/intel/pt.c
>> +++ b/arch/x86/events/intel/pt.c
>> @@ -1685,6 +1685,14 @@ static void pt_event_start(struct perf_event *event, int mode)
>>  		return;
>>  	}
>>  
>> +	/*
>> +	 * Until pt_config_buffer(), the output MSRs may still point to a
>> +	 * previous, possibly freed, buffer, so pt_event_snapshot_aux() must not
>> +	 * read them.
>> +	 */
>> +	WRITE_ONCE(pt->snapshot_allowed, 0);
>> +	barrier();
>> +
>>  	buf = perf_aux_output_begin(&pt->handle, event);
>>  	if (!buf)
>>  		goto fail_stop;
>> @@ -1698,6 +1706,9 @@ static void pt_event_start(struct perf_event *event, int mode)
>>  	hwc->state &= ~(PERF_HES_STOPPED | PERF_HES_UPTODATE);
>>  
>>  	pt_config_buffer(buf);
>> +	/* The output MSRs now point to this buffer */
>> +	barrier();
>> +	WRITE_ONCE(pt->snapshot_allowed, 1);
>>  	pt_config(event);
>>  
>>  	return;
> > [Severity: Medium]
> Can an AUX-sampling NMI still corrupt pt->resume_allowed and
> pt->pause_allowed inside pt_config_enable()?

[...]

> Clearing pt->snapshot_allowed alongside pt->handle_nmi before the
> PERF_HES_UPTODATE check and setting it after
> WRITE_ONCE(pt->pause_allowed, 1) at the end of pt_config_enable() would
> close both windows.

It can happen, but it is extremely unlikely, only costs a little
trace, and corrects itself, so it does not justify a new version by
itself.  If there is another version, I will make the suggested
change.

AI Overview:

An AUX sample taken from an NMI in the middle of pt_config_enable()
clears the flag that allows a paused trace to be resumed, and in one
small window nothing sets it again.

What matters for the importance:

 - The window is between two adjacent stores, during the start of the
   event.

 - It has an effect only if AUX sampling and AUX pause / resume are
   used together in the same group, and then only if a pause and a
   resume both happen before the next AUX sample.

 - The effect is that one resume is skipped.  The next AUX sample
   sets the flag again and restarts tracing, so the loss is the trace
   between that resume and the next AUX sample.  Nothing else is
   affected.

The second window described in the review needs a second NMI, and
ends in the missed pause already discussed for patch 6.

AI Analysis:

First window:

  pt_config_enable()
    WRITE_ONCE(pt->resume_allowed, 1)
    <NMI> pt_event_snapshot_aux()
      snapshot_allowed is 1
      pause_allowed = 0, resume_allowed = 0
      pt_config_stop(), copy the sample
      handle_nmi is 0                      no restart
    </NMI>
    WRITE_ONCE(pt->handle_nmi, 1)
    pt_config_start()                      tracing on
    WRITE_ONCE(pt->pause_allowed, 1)

  End state: tracing on, pause_allowed 1, resume_allowed 0.

Effect:

  resume_allowed is read only by pt_event_start() with
  PERF_EF_RESUME.  A pause still works.  The resume after it is
  skipped, so aux_paused is 0 and tracing is off.

Recovery:

  The next pt_event_snapshot_aux() finds handle_nmi set, so after
  copying the sample it sets resume_allowed, calls pt_config_start(),
  which starts tracing because aux_paused is 0, and sets
  pause_allowed.

Second window:

  If the NMI lands after handle_nmi is set, pt_event_snapshot_aux()
  restarts tracing itself and sets pause_allowed before the
  interrupted pt_config_start() has finished.  A second NMI that
  pauses the event inside that pt_config_start() then leaves tracing
  on while paused.  As discussed for patch 6, a pause in that window
  ends in the same state whether pause_allowed is set or not.

The suggested fix:

  Clear snapshot_allowed together with handle_nmi at the top of
  pt_event_start(), and set it at the end of pt_config_enable()
  instead of after pt_config_buffer().

  - An AUX sample anywhere in the start then gets zeroes, before
    pause_allowed or resume_allowed are touched, which closes both
    windows.

  - A stop without PERF_EF_UPDATE in snapshot mode still leaves the
    flag set, so the overflow that causes a throttle still gets its
    AUX sample, as described in the commit message.

  - AUX samples are zero-filled for a few more instructions of the
    start than now.

