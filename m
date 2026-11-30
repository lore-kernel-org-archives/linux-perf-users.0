Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030790;
	b=DlPL3o3PYQbEDVrbJ/SHDYvUHPvGrzTnoBoDA1r9YM7S554A0hevM0jRshjQDPPtqGOo
	 /YSKcKMWLlV2z/IFNDDFl+bxnEz68KdIWBlrLQm0CaFfcfBe2SQ9dusydSD9U2JGLqpMo
	 ULX7XyZvmvIZYuGp07jAHBln3Tq2dDEtjRmYAi5dQyEIH15MCHA6uD4CyRZ8hEUoyNkjb
	 iaZmBa4B6+pkAnGzWwHcfMcj57MWNaoJc9/usEshmsmtdMw8gNppwibhOwI/pTIjHVycb
	 DDmtSlYAFAOY2tPa7ixsloqInZEDP5pGP2fIM/BqTm/gw9UXzz0CinbZtfW/p6OtFsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030790;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Kov1F5exzL7wKVJ1AsBuIOUdLCGWXCYVbaNmaxkrHtU=;
	b=i+ZyQgV6zGNT/UnBXiEzZFJSRffbodzubYH86wGBoL+DaYlY5PytMPiukPu+akgNS5BM
	 9uTH63aiORDb+fJrrLxn6ErMkAKalJCiuPAGjXZKuPKFlMWXIrRS1KNAMsL1eHwJSjYkN
	 AE+a97+kakBSSGmG2Z8Tw1r9IRNejyUzabz9oRa5dNz2oy9f5wHrSZWCEI3IyuKWecfzE
	 JCaaw2Zkops9i4mBOUv7G5EUHTHHz4bNX3wFb4NoaTZQ/iJB3xHPOF08h4ocFeONntinV
	 /GK64ukR5Cthp+VlS4Nlzg6nzGR2Qm16BCuQrRJxA/Ig3fyk6LREd+TnNm7Ed6auApQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vdtwTe8k;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16645606A329;
	Mon, 30 Nov 2026 09:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16645606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vdtwTe8k
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 74B661595;
	Mon, 30 Nov 2026 01:26:26 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D4C1C3F7D8;
	Mon, 30 Nov 2026 01:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796030789; bh=yDfDjk72QQLCtkoB+Y1p7f2JopHXL8bte96p9osW+OI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=vdtwTe8koT/lR1In4PrgnmfUKnr5pfDwUT0N9RtC39wUhTOAbS5kB/ZuAjpn2pKQW
	 1zhdGdzhBy3FwcOZ/PxwzanQ4RwronMQGMBYfbA8/WjE5UUnMZVCXF7CrSjI1uNdY2
	 EFImXXLY0GT+KM2jbSVHFaOJiSEDOsWQYs0wAciU=
Date: Mon, 30 Nov 2026 09:26:26 +0000
From: Leo Yan <leo.yan@arm.com>
To: Johnny Fan <johnny.fan@cixtech.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Will Deacon <will@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Hanjun Guo <guohanjun@huawei.com>,
	Jeremy Linton <jeremy.linton@arm.com>,
	Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Al Grant <al.grant@arm.com>, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH 0/8] ACPI: arm64: Support PMU on Heterogeneous Systems
Message-ID: <20261130092626.GI861809@e132581.arm.com>
References: <20261116-acpi_arm_pmu_registration_hmp-v1-0-0371d4eca626@arm.com>
 <aweWJpk82HgKFshd@JohnnyFan>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aweWJpk82HgKFshd@JohnnyFan>

On Thu, Nov 26, 2026 at 10:15:02AM +0800, Johnny Fan wrote:

> Hi Leo,
> 
> Tested on a CIX internal development board (Sky1 SoC, 12 cores,
> Hunter 0-1,6-11 / Hayes 2-5) with the latest internal firmware, on
> top of 7.3-rc7.
> 
>   arm_spe_0/cpumask   = 0-1,6-11
>   armv8_pmuv3_0/cpus  = 0-1,6-11
>   armv8_pmuv3_1/cpus  = 2-5
> 
> SPE sampling works on the Hunter cores, CPU PMU events work on both
> CPU groups, and the boot log is clean. I did not test the TRBE sinks.
> 
> Tested-by: Johnny Fan <johnny.fan@cixtech.com>

Thanks for testing, Johnny!

Lorenzo's series [1] proposes static fwnodes to store GSI data. Those
nodes look like a better place to describe IRQ affinity, I'd wait for
his series to land before respinning mine.

I will add your tested tags to the patches you tested.

Thanks,
Leo

[1] https://lore.kernel.org/linux-arm-kernel/20261130-acpi-static-table-irq-probe-defer-v2-2-7e854fe7aecd@kernel.org/
