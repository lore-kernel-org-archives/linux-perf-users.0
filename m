Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350552;
	b=UeIoGzxOPRvfMhae4CZCZAQ7NsaE9dtVSAQk3awzdidS6PWV2qEyTkS1dsUbTdm0JVnE
	 XryvLgDXy+BFSjdGM4SMSTGapW5WhORHRSfyJ/W+pF0421Pkgw9SDL6tEuqOoau5enT0z
	 lMa2kSCnYXp7o0puP+8EmhuLf/4sf4S4M/y0W+lzzDeHstEwLoZzS4ufWdUx0d1QMHDFf
	 y027hvbM0bEInycLKMylrCDcEai+NAdLWrcckRymM/bbaKJsOJ8JvgSp9JvyxNoCTb/GH
	 ECxCqOu177Pwha2Ib+r8joRH5yNY9GRqUSK3F/PkcsNGJuTV8ja3pz/jbpIg/p+LTdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350552;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rDtztS11tn/d7eGAwlu8ifgzjuU+iH3yPevgVdMTNgI=;
	b=vyYnQT3SwvYvTeLTwWjDHbYTLvR7rxchVsbsoRSP/3MIavnlSEUz25MoGmkGGzcfKsvK
	 86mXDuBil1IFDD5a5GXxhe+UbZfnfAN1ZoHl4M954zaj0+9kS+5NTf7hXAN9flZxf74Bn
	 3Yo+8Z8oiBh4H8cOD96QvktAZrmoVfHv/Ymc8hG3yMnqyBo6OxnOCMhsDv+HS7Ex/X9zv
	 Y8nK13yCN74i7L5xXcZZ7dar2WrnQV2XYLBr/vxvUDvoXBHzNSsmdy8JIw5FtvoYd0lq4
	 ZAdUY2ywNwzpcxcl2ug56eHw9pjmAhZU3Iq7ouh1hqYiZDg8yhhDJWEqVhm+UGeZbxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rhss9cKY;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FEA2606A31D;
	Tue, 15 Dec 2026 16:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FEA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rhss9cKY
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D81FA497;
	Tue, 15 Dec 2026 08:02:28 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 23CCA3F632;
	Tue, 15 Dec 2026 08:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797350551; bh=YFXU6IbLyxwTTPxoF7VZHGJzfoQcUzXTODlrFuaqsdY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rhss9cKYPlZhn/GXXzflkGlRLcELsflB2MznITq80UOZl9Up/A7/5b1zUxOQdYoxf
	 RTvo5WeUUK23rE2+UHUGj/euiTuwBxiguzynAPvt3plZAtab83WqcKH7a8ygujiEmq
	 W6qO80kVKk8AnveC1nIx/zVDFROkbMQhFyUgpOfM=
Date: Tue, 15 Dec 2026 16:02:28 +0000
From: Leo Yan <leo.yan@arm.com>
To: Puranjay Mohan <puranjay@kernel.org>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Rob Herring <robh@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	James Clark <james.clark@linaro.org>,
	Kunal Pathak <kupathak@meta.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
Message-ID: <20261215160228.GI7232@e132581.arm.com>
References: <20261214143216.238361-1-puranjay@kernel.org>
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
In-Reply-To: <20261214143216.238361-1-puranjay@kernel.org>

On Mon, Dec 14, 2026 at 06:32:14AM -0800, Puranjay Mohan wrote:
> BRBCR_ELx.FZP is set for every branch stack event, so the branch records
> stop at the counter overflow, while the sampled IP and callchain are
> taken when the interrupt is taken. Branches in between make the newest
> branch record disagree with the callchain leaf.

> The freeze keeps the overflow handler's branches out of the records,
> which only matters when EL1/EL2 branches are recorded. With only EL0
> recording enabled, neither the handler's branches nor the exception into
> it and the return from it are recorded, since exception and exception
> return records are only enabled together with kernel branches.
> 
> Set FZP only when the merged BRBCR value, which is shared by all events
> on the CPU, enables EL1/EL2 recording.

I agree this improves user-only profiling. The kernel is a prohibited
region for BRBE, and the PMUv3 driver already leaves PMCR_EL0.FZO clear,
so counting can continue after overflow. Leaving FZP clear as well lets
BRBE record branches up to IRQ entry from EL0, consistent with the
sampled IP and the FP callchain.

> With FZP clear, BRBE is no longer
> already paused when the interrupt handler calls brbe_disable(), but the
> ISB in the PMCR write that follows it still orders the pause before the
> records are read, so only the comment needs updating.
> 
> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
> bogus traces with the freeze, and none without it.

A side topic, could llvm-profgen also check the callers if the leaf
doesn't match? This might help with kernel profiling, where FZP
stays set.

> Suggested-by: Kunal Pathak <kupathak@meta.com>
> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>

Seems it is good to add a Fixed tag, as Sashiko suggested.

> @@ -511,6 +511,10 @@ void brbe_enable(const struct arm_pmu *arm_pmu)
>  		}
>  	}
>  
> +	/* Freeze only if the overflow handler's branches can be recorded */
> +	if (brbcr & BRBCR_ELx_ExBRE)
> +		brbcr |= BRBCR_ELx_FZP;

Could we spell out why leave FZP clear for EL0-only recording?

        /*
         * Set FZP when recording kernel branches to keep the overflow
         * handler's branches out of the buffer.
         *
         * For userspace only recording, leave FZP clear. The kernel is
         * a prohibited region for BRBE, so recording stops on IRQ entry
         * from EL0. This keeps the branch history consistent with the
         * sampled IP.
         */

Thanks,
Leo
