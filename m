Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122589;
	b=WQ6wanvdXqxKuKl19VZZHs9lVZDS/h1Vfu/aqgG5Vwig1NuzeQaKAUxzXc6NLP/6DtE8
	 TD8TfuM6HiqqCoRjYBTm9Ab6JTKo0WOVsWRBJk8n8sbOrIZfqLxc/Jj9rRYCBpJRjjDiu
	 +nCDMj5aguissEoqoLn2pZEXvV2vdxs5a8OZoCTzvZKTNtTF46wCaaPpQj2pu/r6BA5XS
	 7oVFu9bd1SteSqAu+0mbRthm95aqb1U3lkR/H788XRUbMfFOnfVWqxRFP8WJ5NokKVAcR
	 yAZ3uLbnDZmZOnbJRBnY9aIW3Qfji5KUw4cuo2O8s6bn+kIG3dQ+4s1c7sllsSUJ/oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122589;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:CC:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=apGQWd3tCLOoIOagPEgIw1v1QwaVhb/ZFF8Hc0y3e60=;
	b=0lcouV3BQu/5J/Kzkij+uEFUYaqv6KzVPhN+lZeOLZoz3b9nuv8EAt9FjbahyGAYKl2K
	 3D6RDE2/qOfgXBijlxojPl6pkW+DcG37Hk4icAAuonREtolj2dlBxir5r4f8jPg/ID4Us
	 zdkmkKx+MhtXJooGvi6Ov0RX5qwPrAa+7gQX892LFCM5no/7oeGDdSNzbQKORg9tMD1KI
	 at9zDpgfitYsfqGIxDQV875Ji+Xc5C0On85ZedohFNG/JDL9IED9iCQRfBl7ishASwH9h
	 LJvPsNCSKZLHkJvYoWhR/q8P7F0L6qPEYBOmdH1SpHHbYsv8YQ5sKRb3OohYoT48x8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IooxEXRp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.6
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010006.outbound.protection.outlook.com [52.101.56.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB39A606A331;
	Tue,  1 Dec 2026 10:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB39A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IooxEXRp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A8/mNvzWgxT9O3n8tM6bLPtTTDizUrJKXo5yTvN6PobKQhR6nDnblKUJCaP01twKVwxv/CuqM/drQHOPWsS1uwocFiVePl4HlZ1N9+huztFSq1KhcceOBbint7bGUNeXrCbcNozkjlgEgvwptVS8XNVxCCGmik9VektzbRfL/le89dcx+wzNYNkql0N4QOMUMXKjC2dCRVdHvPxC5LZl2D2SmVMaeJ2AD84Oyhx6Vnchki/SmIl71QjbNDM8jHidLbqiHkjRBwZtceDnvShWEt+Ofl58IU4MfUFCx7ea10U/6tZEzrvb/fhMGu3xPA2N7vji0Ak6mBYEtShcdqCXGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=apGQWd3tCLOoIOagPEgIw1v1QwaVhb/ZFF8Hc0y3e60=;
 b=X1bjMLx9RpQuTM925hGsWjkaUcNh1OhKCrl3p4PIlcFOxUKDq2bT6N/owMky8mD8dY4S/vOZAwDHXJMVI3059M+Pi0X7nPAO2rJNX0rlBjeA/4K8HuXcK3cKLUbA9x3K/zB/6M1NfTkdHZQVetlBpPRTr+doJ5Ft7xtKS+dQAOGY0/XbLqkcxG9Ys0qBcCIu4++8NMAlvoOg6yIykTgEu5FYdZbkzlPFnBZ0efVhOP+DRtvpnoGXRq7w35uGw7gWzUhU521r0n4gUh/FEpVjBXj4E7CCmXdLKxq1dMyMB4A+d/sz07Kwm1YijimbmPAXZCRSoBwh5A18aN+mUoco0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=mailbox.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=apGQWd3tCLOoIOagPEgIw1v1QwaVhb/ZFF8Hc0y3e60=;
 b=IooxEXRpwPWvJTASOC3knnXnKdYt0WepbuE3QeAIdmVJZCN9aFayRAP8j8y8wcqUt7Rfvcn9OTuKT8/PQZgmXnox75/PwBdPCwbBesMErl3SCw+2u25Fs9BFvoMrcd/QuqFOk0/6NUEIbJHzAaYKHU7SdcZb9t2EZ5lQ+V1VQvo=
Received: from CH2PR17CA0019.namprd17.prod.outlook.com (2603:10b6:610:53::29)
 by SN7PR12MB6984.namprd12.prod.outlook.com (2603:10b6:806:260::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 10:56:22 +0000
Received: from BN3PEPF00022BC4.namprd05.prod.outlook.com
 (2603:10b6:610:53:cafe::54) by CH2PR17CA0019.outlook.office365.com
 (2603:10b6:610:53::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 10:56:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN3PEPF00022BC4.mail.protection.outlook.com (10.167.248.216) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 10:56:22 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 04:56:22 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 04:56:21 -0600
Received: from [10.16.45.132] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 04:56:15 -0600
Message-ID: <dc8cf79a-18c5-42c4-9075-895253e47032@amd.com>
Date: Tue, 1 Dec 2026 16:26:09 +0530
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Ravi Bangoria <ravi.bangoria@amd.com>
Subject: Re: [PATCH] perf/x86/amd/core: Handle overflows of counters stopped
 by a throttle
To: Oancea Catalin <john3@mailbox.org>
CC: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim
	<namhyung@kernel.org>, Kan Liang <kan.liang@linux.intel.com>, Mark Rutland
	<mark.rutland@arm.com>, Alexander Shishkin
	<alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, "Ian
 Rogers" <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, "James
 Clark" <james.clark@linaro.org>, Thomas Gleixner <tglx@kernel.org>, "Borislav
 Petkov" <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>,
	<linux-perf-users@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Dapeng Mi
	<dapeng1.mi@linux.intel.com>, Ravi Bangoria <ravi.bangoria@amd.com>
References: <20261124211146.61378-1-john3@mailbox.org>
Content-Language: en-US
In-Reply-To: <20261124211146.61378-1-john3@mailbox.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC4:EE_|SN7PR12MB6984:EE_
X-MS-Office365-Filtering-Correlation-Id: f095a23e-7ed3-4269-09b1-08df4f99bc9c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|7416014|10067099003|56012099006|261022105027099003|261028144727099003|261026140227099003|261021123027099003|261026121527099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	CJPMebifbvC6UPscJZIncWemKEsBMTo6zJ4377o28TbkRKGmTvPlEJM+m9GGDzarYDfKvt354GoKfFeoXgln1M3rNKGJUOxmPNTSt+ktaG2ZzsyjnPw7RQFREXQiGzFe6qoD2A8PTd04+NOnpugaZGmyCIvzmGcSMhP31qBY1KY5x+bWrRdlb0cZJUcQQb1GqRRUPU2EiB5sf+dssy5wYDR8o0Hg61uSITDn9aV9bexCyvRfTPdOhXBXCY1CmWFx8joF36t+fk/WvCCxEHzCuQOx5TVGyzRdyPwjZz3bZpvGTPbucz06MKmut2WZZY/f88p+JIo6aCz1nEeibY/DsXrht/zwnTBW6YGdNDsP9msDegxfXILzmjhM/gMukoAIfu75urRHYYAQazo0yZqyXAHQtq2QIh/QIMhEPsoi82RkUH+UqqD3AHdhJvKSGqginvWk5qmdUr7Dcdhj/TT4RUp02jbvyw88tkZhstMWx7sN55qP3fe7zet4LvYF7akNR3qUHcc1rLav98hGa0QiO4+mtZPaeJ4cOzaVGyl9wl7Ii3J49BqlY2ohvC2wLSlNDm99Pnk4CP0FXZibnt7k5FwLcUWdOwHgkB5GL/VksK/nAE+yuOuFYYVzD22MMh/YrvC/4CgL5/r2lMK9b6Vf7/PgY79s8aSFCK5nvuyttJWr7H4+ut6XV/KxsQMVOCGhsQgHNWrsY4HjyLZKwS4ZTg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(7416014)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261026140227099003)(261021123027099003)(261026121527099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	05gzFwILYhbZ6YoKQMGGe3sytcbR2cZaQWzoBTjeoIQtgw+auWttOkDTI7itatqWkQ/CClTxigvOV7yJ4mM/OC+ASMevqh32NbXhHoHj8Y/jCo+X4xOZmF6BID8FbNJwQDGi2Ckia52gtyaYVx28MYkI3SGVbuRdAxy8KCjxJFSGKwl8EBKOWtR8k+E5JXlCyKQeXbUQ59Imv1GEvSQf98sc1JL36PEerOlP0429sXmuEaD/veDZSEZ1sOgsKr885km76O96HrgThfo06P10wVF53gNYIesYce//2edvEfzsB8LOyGD7mQpyg3xfq5FVe316a7aRq/puVHGDfu/7jplnB8tug9jxhYou4BNF8Ug4DMBGa6hLdKPdNm9uMfpa5jGQFS94OVHUunIpnoJ8/LDrNMo2343dq9U2Bvxqu4weGTTx9IL3eLaY4Sm2H3Pi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:56:22.2397
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f095a23e-7ed3-4269-09b1-08df4f99bc9c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6984

Hi Oancea,

> amd_pmu_v2_handle_irq() reads PerfCntrGlobalStatus once, handles the
> overflows of the counters which are set in cpuc->active_mask and warns
> about every status bit which is left over:
> 
>   New overflows for inactive PMCs: 2
>   WARNING: arch/x86/events/amd/core.c:1031 at amd_pmu_v2_handle_irq+0x86e/0x9a0
>   Call Trace:
>    perf_event_nmi_handler
>    nmi_handle
>    default_do_nmi
>    exc_nmi
> 
> Throttling stops the whole event group, so perf_event_overflow() can
> stop counters which the loop has not reached yet. When both events of a
> group overflow in the same NMI and the first one is throttled:
> 
>   amd_pmu_v2_handle_irq()
>     status = 0x3
>     counter 0: x86_perf_event_set_period()
>                perf_event_overflow()
>                  perf_event_throttle_group()
>                    x86_pmu_stop(leader)    clears active_mask bit 0
>                    x86_pmu_stop(sibling)   clears active_mask bit 1
>     counter 1: not in active_mask, skipped
>     status = 0x2                           warning
> 
> The overflow of the sibling is not handled. Its period is not set up
> again and its status bit stays set, because only the handled bits are
> acknowledged.

I assume Intel's PMI handler as well as generic x86_pmu_handle_irq()
are also affected?

> @@ -1014,6 +1022,10 @@ static int amd_pmu_v2_handle_irq(struct pt_regs *regs)
>  		if (!x86_perf_event_set_period(event))
>  			continue;
>  
> +		/* Stopped by a group throttle in an earlier iteration */

Nit: Can this comment be more explicit:

		/*
		 * Group was throttled in an earlier iteration; re-arm the
		 * counter without delivering the sample.
		 */

Thanks,
Ravi
