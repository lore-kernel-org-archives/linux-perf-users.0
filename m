Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810610;
	b=p6Wr/6vc8mhttULpCvLCPg9N8aMbH/FH/rnKcTF+LmMeb7kn383850k8dDzj4th3THBM
	 nuUTC9AHUyns1yCeIfFVi86bLIuSLvVcGUtlZNLXl4RfuDFiiiNSkBJfDPX7iEBA9VOpC
	 MV+8ckioyp/HmcNfhXw0y5wwfe/H+429LHFiz+bspEwNHEI89bHBqBSEmZmEoI3ay9gn5
	 DGTCDfGymfs3ktVVC60H+AZCJMfTO7J9K2OdyWBNq/xAr+SZcK8GrwWd/qSIGswpA0nna
	 2KGiWw12bp2TjVlBkgSVO396jOGsZsiVyGCE5bcrYqR1SiVBdZ+ordMG2pYZ2YFtnlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810610;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lAKGkK4FQ7nm56OqzaKJoG4GX2Wz6gqLg+04ewyxHG4=;
	b=K4rMCutl3hWtlcbCzvYUXzpQCNjLN/eafbsbnccuNtL7bie8YFCzTROzFbKy1V3vDpLw
	 8SxWkGwFWybTihT85Qwq1S4s2WmX5DkoUaToNt2B6V/0ifWhSsLJgkixt+cJxd1zxFCH6
	 XoG2vBd0AgihSJbdK3aVJ4l9nNqejKJ3IBxwxmpmOL722MZnnZr8Ni8IORXaG9LZpP9Uz
	 y8iArL78D5FN1kz8y3DaJluc1c4HWDHFcyrzXZsNnreYIEZ5ehtYEkRqqGc59oni23qtW
	 YLXFezjcjFHXZheh2ErkEOv3CrRxsByVG+dSCxrv8WWh5hsAmRfSpvxcLyEGE6CtvMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AOoQNdXW;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47833606A330;
	Wed,  9 Dec 2026 10:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47833606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AOoQNdXW
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3255E1476;
	Wed,  9 Dec 2026 02:03:26 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8ED0F3F7B4;
	Wed,  9 Dec 2026 02:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796810608; bh=fVJGz2VX/p4RMpEqYn6RBjXfTdxFhHMbOPTTnJsVCIc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=AOoQNdXWTGcqDS/GWekkCPau4Q1Huy4mRjD+sc63X3KN6GHg7dpUwo2E85fPsIR6h
	 O3gLN6JaD79v4C4MPoFhZrTOn/MaS5eeibZ7SEWY7eiJNQSKPuglNSDHm36t+Bd0ZI
	 ygT2cF0AY6yIkqdUJAzJU7jOd/1vMKGRlm6krCn4=
Date: Wed, 9 Dec 2026 10:03:26 +0000
From: Leo Yan <leo.yan@arm.com>
To: Sawan H N <sawan.n@oss.qualcomm.com>
Cc: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
	robh@kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	ganapatrao.kulkarni@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
	ashok.raj@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] perf/arm_brbe: fix shift-out-of-bounds in
 brbinf_get_cycles()
Message-ID: <20261209100326.GA8500@e132581.arm.com>
References: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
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
In-Reply-To: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>

On Mon, Nov 30, 2026 at 01:32:17AM +0530, Sawan H N wrote:

> @@ -187,9 +187,13 @@ static u16 brbinf_get_cycles(u64 brbinf)
>  	if (!exp)
>  		return mant;
>  
> +	/* (mant | 0x100) << (exp - 1) exceeds U16_MAX from exp == 9 */
> +	if (exp >= 9)
> +		return U16_MAX;
> +

I'd use exp > 8 here because 8 is the largest exponent for which
the decoded count fits in u16.

    /*
     * Bit layout: [ 1 : M (8 bits) : (exp - 1) zero bits ].
     * It takes exp + 8 bits, so exp > 8 exceeds U16_MAX.
     */
    if (exp > 8)
        return U16_MAX;

Otherwise, LGTM:

Reviewed-by: Leo Yan <leo.yan@arm.com>
