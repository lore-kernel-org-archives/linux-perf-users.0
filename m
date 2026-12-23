Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797992829;
	b=Vwr1hA7bjxHIiGmVBsZ9wY1pHnmqcOu0DxQPB9Ao+n8HRrN7wOWSmjeEOo8gHYL/ligE
	 vMUHGX0EJF57fKd6Uvx4YIlGEIu1a2Qk9xQP6aFxqSivd64JKtz/1UyoGmG0RUpC6wcRS
	 SUJOWufKrlxSGgHCj9l9Lem0QXWJg+bOP2ULR1c7bi55mptXvOTWQ/QSqpbnU8YNuO04F
	 L5J/SocqsUE6/TgGAHhM2D+29/lyQNv7bBB/yS72Iz/na196XZ4MftVWKFNEie11MJKaW
	 d5Dg7bFX5QmcP9nlcNP6x7CyYsQNQZTbm3rN0RW+cEdGuE4cbzNXz1dsG45svjz67fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992829;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=75BBGkouvqPpFBLm+3vG3RkeOVWdc9EnZwBVLl32EJc=;
	b=EhXiFyoBcc9fP1u/2t9KjW57Rtmd8C2l0GfDCG7TOmy0aszOnLQFJr6ZEUvXKetAszBA
	 8hOHSPO5IUF6DJHw5wh2DbgxPPGA4BetI8xfGkDSFPEUIVFcD4yOV7EdQYqGpxIGLWYOU
	 56LmgPiCgIclRlTSVsGg8rz1vGhkLMeBmueDI6NXLV9DB1D/UYwIGP2p2LZW06GC48IGO
	 JuNxuZ/sUxAVvutuv0dEhKPJDgNhfOCPiRBSY3mDZ7Ny9X9UuLqVRtz6yGTh3VoeQwFuQ
	 C5ND5topfvKm4fgyb+9JPe4iRARRiW85+CtqRWnl5SArKTzoI9CyXsv3PtMvYN3wFTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="m0bRM9/R";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.11
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012011.outbound.protection.outlook.com [52.101.66.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54ED3606A31A
	for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 02:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54ED3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=m0bRM9/R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pKGQ5YAV4/QYQkaJHAebkFHJISZOyZF++g0kfYhB7j3JG0Eznb9u1khGnCyWMgJQDxYYR/AKJORT4pkblZkFbwLwuQk+b0U4SgEU2DcvUcJHPXBFygPexod1ycM8uwNubIahGDcfVc3srcoPhxb09wrP981uuUbIBKh3cU/yDWnVX7fl62YMmOsZx7wwM0OeOAVhiu5D84QylVDn96fx0MOcgHD3mxMGdfn7LswmKkA14jKZMPBWYEb8KL1A/4UzsDySNoi5UYFqEchJ0fXqb72ZZpWoTaCt0K2b6FkIUA/4HAyEzW15DGy8leS/eOY5G03DXi3TXnK/aejUEWe2RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=75BBGkouvqPpFBLm+3vG3RkeOVWdc9EnZwBVLl32EJc=;
 b=GOnEhfiWNhku5rF6vS6RTvGLcRDEJcsIPrE6OfL9FbTwiVzLI7+hfsrknrvOYuj+yqoDC0JEaTzEjR1Na7GAF1vTBRuoHq5ADX2GN3Aeer/NKa2Gtkfrh3T2Yr4UYa9uZz2ITDG9Rsh1+FDVhaTIkw0D05keGMOPwvckAFUzh1HO8PQfdD0hjp68T7mRPdh3iSGQCqkqLImMAid4mU/76vY9e00wfYoFOBCDB3B/dUJRM3TMXS6vgGnM1UL4cFIGVEHjRTlJlNwAUfmWIJl+r4x2rbwtO7ZFmJ1chvFjAljR0X5OjfBgLpf/NQTLtObLGDIKrp38qOUK1n9niRrWoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=75BBGkouvqPpFBLm+3vG3RkeOVWdc9EnZwBVLl32EJc=;
 b=m0bRM9/R1uQJqOAhhZ4r6IMUsyaQ7fhDmtd8ucEEMr7klh2s64GYvnGla31DPzhu89hX/Dkv6Y6FTnD9B9NTsbuGibZnGwFm0Q8wePcalf8PJjqGtpjWuxXlhONfFOt1lA+vUAnjWlHGN12hIXvqNe25mSLqOhkzhQtsQRLkNBLtYOMta5sMc5m1U2Hj+VsUORWc0hdwsGSgN0QOBk1t4McqwUpYouVgQhp4FvfB9iEAg1Ao0WZk2VhbQsSq/4c8PFBOzHKfOf2hlZbX8Qzqv7M+n7OKhzzeuC4U1UvrDbKHeoF1hylkyURDukz/OOkJ/pmrtazHQhn+h0LCwMTVyQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by BR0PR04MB010509.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 02:27:05 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Wed, 23 Dec 2026
 02:27:05 +0000
Date: Wed, 23 Dec 2026 10:23:43 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Frank Li <Frank.li@nxp.com>, Xu Yang <xu.yang_2@nxp.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, imx@lists.linux.dev
Subject: Re: [PATCH] perf: imx9_perf: Check ida_alloc() result
Message-ID: <pqn2gazoayelsvi7xwzur7m224mzehyxatlbyfu3wcyi2csks7@ibdrmj36sh44>
References: <20261222082138.2240-1-zhiqizhangg@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222082138.2240-1-zhiqizhangg@gmail.com>
X-ClientProxiedBy: SI6PR03CA0007.apcprd03.prod.outlook.com
 (2603:1096:4:285::14) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|BR0PR04MB010509:EE_
X-MS-PublicTrafficType: Email
client-request-id: b7406a79-8dd0-4aaf-b6c1-f2ac5bc9c138
request-id: 51791d6e-1415-4322-7d40-08df609c3c26
X-MS-Office365-Filtering-Correlation-Id: 51791d6e-1415-4322-7d40-08df609c3c26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|19092799006|18002099003|22082099003|10067099003|261028144727099003|261026140227099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	EKqDT00J9q8zODC7ogmkp5TzexVnH/brTNgVrHT1+rgsVyVnPm2aeZporeH+BQmNbFu0MX6GviK9VEvmEKIdQVFxiYVDtIsrBrPJlUJsiqKlLq16c86E80gejTNE6j/+cEIYttfDX0neTZYHTIp0iMTGp9QCH2GDSyxtAEaVhXo1cKNwgNF8s4QfiZMuXVbR/U7Io4fvyaUHMf2kyQlLtb7U76G4WWcoSZ66Slnc3YjUCztzZCamQxZuv+er2AFnecUJtqEchonYwe3BD1IyOrHhPCQpNOr3y8Ghxst43ADlYiM9Xr118+Eg9USYI5DciOrsWG+WTzBpp4eDZDV1koBos1XZ+q0i2oPq8Iqc385XV+qsQtF5bU2fNnqSTplvXOcV1XDZTodRFg388cjvYfssdcBO9rPNLtfmYrl/7M57HvaF8ffB1Rx+B6fKtk6uY18UtYNWEl4/EbsVv9ZkyjDLoAhVxeEEw7cS0IIS/9r8fOIekVDqsNRD0/gV4RImTMnCZJvhq/0d7C6pC78ueToiUeHO8G+pZ3zxwmIzrLaglxCoLedLyjvvGyQrYYrbG5zbZ+VCfx0avRM6qDJAhY6l+qTUvSGbitH8iqjk+kAfcx09pUfC6SckhUK9Tny0Gy4F2Cf3x6iD36fUBktSDwcCfC0glOvLdNLu3zjbiNM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(19092799006)(18002099003)(22082099003)(10067099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zV+l1Pq16MdOm9k5vE6FSL4EcXhFnL/B35XUMlpAI6OCKxQQCl5hHdNnpcDi?=
 =?us-ascii?Q?hDoxdvGFSiVOpWxHFM8L+SW+OZ3x/wysjYVYh44jog6terHeA+tXMR2njYdY?=
 =?us-ascii?Q?/RdamN0eEeng6SwGyXPkTq2yLoXI8tFHSXzUl/Zov6oRjX6XWW/rjw6NX7MI?=
 =?us-ascii?Q?KB2noV1MHbqIz8FWUyy3veU0xCvtVoAPAek/hTyFwk2mEN9ac2PeQV4B/fHX?=
 =?us-ascii?Q?B8AFL0sZWoB44ktyp5OaFJhAtb0c75Hs6vXBFmX6uFFdXFLcWYG3Iqp03/oZ?=
 =?us-ascii?Q?n2kV8dOHhi5Pp6yvIZGWn1w6TcTKg+XrJtfEG0DX8VAZJfkSfB2asiFcKSGN?=
 =?us-ascii?Q?O4c8q5G2z74yAD6nW2ZG1F/NAIArhkotQrRNAOA08LlxQr96zcN73/CJ7gRN?=
 =?us-ascii?Q?GhJ7/4W1vTmf+AzbjGWB9LRYS315R8uhiF0zTlwnTLDg2Qzw6twwIf6Vsoy5?=
 =?us-ascii?Q?foihkpOtrwa9XeE2L/hJ2ocqX3kTI1DpLta1SUupQyi0sKpPySHLEp5FZWp3?=
 =?us-ascii?Q?oKHj8D/c8I9Kdpmhz585UzFIgQettI38l7xzG4rEcI9IhJWU4Fn2c1O45CVx?=
 =?us-ascii?Q?6f1Iz2MNUG8j+ki3pePKTqUjqvUS6wuqbAu67JqzAs1mN1Hh8lmcwsXn0mT9?=
 =?us-ascii?Q?lYelKgCvrhhAsFrtoli7RJhQ13QRQ2w1CZ7j1I5jYnrsw3dbx7IvpL3nANaS?=
 =?us-ascii?Q?qA/GYj7TCzGKiwVnsarkOpCgwrNoL5ZZZ8tmUJpgxkZKsyiTzCBFw/Xmp1xq?=
 =?us-ascii?Q?Yh+L+16ZwNqsJzuL6H67RkekOhKjkuR5krQm8zR1eggOwjuurQcG4zB+uC8B?=
 =?us-ascii?Q?QG5obmsNfTcIGp6H6HPM+CilhtnBrizW7x2NFVZlV5mRl9G0vm3bHyZPoUMx?=
 =?us-ascii?Q?s5NjYJgE/X26cDAoV+wV/235Y1mEmP4w+rwsSYapatLEFNK6Nu4a0DDllUCr?=
 =?us-ascii?Q?KdglZD3l30YcMyIiRT+PFx61vX7O9Qjxu0AGkWa6B7ZPJyLDKBnACAuf3aT/?=
 =?us-ascii?Q?aK04PWrFw5zhwxTfa3AzHQsaIl7VGTkxbjGCz9vREvKJFpujaAH7QmUwAVyP?=
 =?us-ascii?Q?DTr/ghYQ6SMGOGmPjZ9fTyJDe9OBOVElETnGpJZwhDjF+QZuMvr2w/wV/vUu?=
 =?us-ascii?Q?ni7c4OSQY2GmU0WQ2Y9p4KrB32AL+rJ3E+e4IXmNfoptkLWxbMv+iIScmHfF?=
 =?us-ascii?Q?+jiW+t0WBDtZ9L06/BJNOhkk3AmTLr2eDAmdLFRg/6cla3qpDFN6UdVjHA+c?=
 =?us-ascii?Q?twiubQHGDCpxu7eQhkBBY8WH9vsckg3vxMFfTzaWfxvAasTcUM6/PDExoftn?=
 =?us-ascii?Q?yCaUM9xbQFca2F37Mr3l+hlAwSA3uT9l/xacE0TBhm2N2oTn3TEfEZOJm/tR?=
 =?us-ascii?Q?fRwwqZgDaswTQdfNwhJZOKkI1btV4weGyuOGT+03eqCp5U3THZEwojTHQKy0?=
 =?us-ascii?Q?OxcraEvjTZgfVCFGld5JwaQWACmERz9RjozgB+t/g4uqIC2sKirnpuwvM8xU?=
 =?us-ascii?Q?4CnSUuOObavFNwg8P/HeeG9kapRtsbliaklHZG3UAaoJYeqqab3PFTL9YYqY?=
 =?us-ascii?Q?aON1t0YgtNrjMvz+wOauDd19GRXOruEejfu64FPWDf1IK0nCSojVYQDuil4J?=
 =?us-ascii?Q?+DgPBzjl3Ndt1vRUP7zTcW1qEdHAFDG4/DYwDB388nS5rqvRE1uUurxzRk5V?=
 =?us-ascii?Q?0Y/Tyz39EFqbc2x9VlfvHwfUX4eYE9KYu0eeytQ86NXkpMogXW8kEgFkBDqm?=
 =?us-ascii?Q?oPTKlEA51oM0HKY5IlrGo3bM5QI51Bxyom3BFsJGKc770oFRVDoY?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51791d6e-1415-4322-7d40-08df609c3c26
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 02:27:05.2141
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 42t1H4cMEDW4onjfPiCPbdxZ2SMLxKBZ6n0dUBCR4Qfp13sMI1CveoEliSh8zhWQnxKeGr/JeWAW46gli0/EJXeZNetUSvN3UWITJR5HGjQLRw8sC7AOZ9VskHJ1fRo0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB010509

On Tue, Dec 22, 2026 at 08:21:38AM +0000, Zhiqi Zhang wrote:
> ida_alloc() returns a negative errno on failure. ddr_perf_probe()
> stores the result directly in pmu->id and keeps initializing the PMU.
> 
> If the allocation fails, the driver can create a name such as
> "imx9_ddr-12" and try to register a PMU without owning an ID. Check
> the allocation result before assigning pmu->id and return the error
> immediately, matching the pattern used by the i.MX8 DDR PMU driver.
> 
> Fixes: 55691f99d417 ("drivers/perf: imx_ddr: Add support for NXP i.MX9 SoC DDRC PMU driver")
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>

Is Cc stable missing?

Otherwise:
Reviewed-by: Xu Yang <xu.yang_2@nxp.com>

Thanks,
Xu Yang

> ---
> AI assistance: I found this bug. Codex changed the code; I reviewed the patch.
> 
>  drivers/perf/fsl_imx9_ddr_perf.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/perf/fsl_imx9_ddr_perf.c b/drivers/perf/fsl_imx9_ddr_perf.c
> index 739c6567cd..2fc4d35009 100644
> --- a/drivers/perf/fsl_imx9_ddr_perf.c
> +++ b/drivers/perf/fsl_imx9_ddr_perf.c
> @@ -797,7 +797,11 @@ static int ddr_perf_probe(struct platform_device *pdev)
>  
>  	platform_set_drvdata(pdev, pmu);
>  
> -	pmu->id = ida_alloc(&ddr_ida, GFP_KERNEL);
> +	ret = ida_alloc(&ddr_ida, GFP_KERNEL);
> +	if (ret < 0)
> +		return ret;
> +
> +	pmu->id = ret;
>  	name = devm_kasprintf(&pdev->dev, GFP_KERNEL, DDR_PERF_DEV_NAME "%d", pmu->id);
>  	if (!name) {
>  		ret = -ENOMEM;
