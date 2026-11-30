Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053915;
	b=g48UtMPqcjzLYoc4pSfWzfh5LG/Q6NdGpipm20MIMYmUsCn6OWTwsv+1MUlYs+t3qg8r
	 l6IMiQ7Nokew3aJp3CQRNGTtTzi+pWjOzHvBNI6W3wPcKiPGxRVZj3rNE/0x20LjLbpwv
	 Bzjx5v3jNR1Q5djrN+DhuGdgSHcpoY6l4aVFLDRV/dCt99+ztGVe9Risr0opBHAiseQl5
	 Rx8vNvQKJUuhsVztBUIrtsR0cWewNFj7hZYWhMgtwr4KbvfOrFk6OpIANtiJC6YtY00C8
	 ddWr1VS0gWkuX+wIy5HCPKT2ARD4kCDOPifmpGHCRLGH3ppEzFY6yBFNm1IaiIcYWBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053915;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8jrihXcDVOCzexP0oTMBPwUP2nut+QtLfLZJFa0HJes=;
	b=N6eFgHRwfyGeL6vbSLZjoCwiJ6TcgIbPJp3oQ2HP3CwgbYgUIJrTmcFhbof791BxF9ZZ
	 lpCeodo047+qun6MTAGjwHEirL3M01RSwVW4gn1/BB4/gnJRX6J2RGzi6Rt3jv+eZVfJ1
	 Lk47+7eH8vzEVrYzuEDukwuBtHu2Y5cbKpGCpvDV7aApfXoib6yYMIJDa0v7VACgRk6OE
	 MyLeNCKEw8wAXDffezMg4Ki9roJwUeNH6DNmPcXTPjuSvT92KOThkerzqX/4Ec53UXB2n
	 DOuTxBTu0JtitXIX/+CGD8yASwcAGmPZtGYskIxUbO2Uv0UwmF/3oVf5ZdHKn2kmn0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fbEvmeJ9;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F4F2606A31C;
	Mon, 30 Nov 2026 15:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F4F2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fbEvmeJ9
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2580C1595;
	Mon, 30 Nov 2026 07:51:51 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 85B3C3F86F;
	Mon, 30 Nov 2026 07:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796053914; bh=5UTm91gIUApYbdWmAQ8KOVzlcRZScddCvW9pwh1h5TQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fbEvmeJ9tt10GMAOqN5fXdGet2XONTdUy++YIwGUHBLrq87PhI3Z8Azpr2tu0yJX0
	 pogn0y7orlSs0sZ85g6awgc1zv8nPZrbUT9XmzN6aRPNUHT2rHWaF8WHp1vNI4tnAk
	 lSUudPtPkwqJwIxQOYqdijlumcjwf4miY8Hykh/M=
Date: Mon, 30 Nov 2026 15:51:51 +0000
From: Leo Yan <leo.yan@arm.com>
To: Amir Ayupov <aaupov@fb.com>
Cc: James Clark <james.clark@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Daniel Pereira <danielmaraboo@gmail.com>,
	coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 2/4] coresight: etm4x: Skip features requiring
 unavailable events
Message-ID: <20261130155151.GM861809@e132581.arm.com>
References: <cover.1795196854.git.aaupov@fb.com>
 <af7838ccf521e6317dbc3ef706dd4b8c979740fa.1795196854.git.aaupov@fb.com>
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
In-Reply-To: <af7838ccf521e6317dbc3ef706dd4b8c979740fa.1795196854.git.aaupov@fb.com>

On Fri, Nov 20, 2026 at 10:54:32AM -0800, Amir Ayupov wrote:

[...]

> +static int etm4_cfg_check_eventctl0_support(const struct cscfg_regval_desc *reg_desc,
> +					    unsigned int nr_event)
> +{
> +	u32 requested;
> +
> +	if (reg_desc->offset != TRCEVENTCTL0R)
> +		return 0;
> +
> +	/* Parameters can change after loading, so check all writable fields. */
> +	if (reg_desc->type & CS_CFG_REG_TYPE_VAL_PARAM)
> +		requested = reg_desc->type & CS_CFG_REG_TYPE_VAL_MASK ?
> +			    reg_desc->mask32 : U32_MAX;
> +	else
> +		requested = reg_desc->type & CS_CFG_REG_TYPE_VAL_MASK ?
> +			    reg_desc->val32 & reg_desc->mask32 : reg_desc->val32;
> +
> +	/* Four events use the full register: do not shift a u32 by 32. */
> +	if (nr_event < 4 && (requested >> (8 * nr_event)))
> +		return -EOPNOTSUPP;
> +	return 0;
> +}
> +
>  /**
>   * etm4_cfg_load_feature - load a feature into a device instance.
>   *
> @@ -149,6 +171,7 @@ static int etm4_cfg_load_feature(struct coresight_device *csdev,
>  	struct device *dev = csdev->dev.parent;
>  	struct etmv4_drvdata *drvdata = dev_get_drvdata(dev);
>  	const struct cscfg_feature_desc *feat_desc = feat_csdev->feat_desc;
> +	const struct cscfg_regval_desc *reg_desc;
>  	u32 offset;
>  	int i = 0, err = 0;
>  
> @@ -162,12 +185,28 @@ static int etm4_cfg_load_feature(struct coresight_device *csdev,
>  	 */
>  	feat_csdev->drv_spinlock = NULL;
>  
> -	/* process the register descriptions */
> -	for (i = 0; i < feat_csdev->nr_regs && !err; i++) {
> -		offset = feat_desc->regs_desc[i].offset;
> +	/* Validate every description before deciding whether to skip a device. */
> +	for (i = 0; i < feat_csdev->nr_regs; i++) {
> +		reg_desc = &feat_desc->regs_desc[i];
> +		offset = reg_desc->offset;
> +		if ((reg_desc->type & CS_CFG_REG_TYPE_VAL_PARAM) &&
> +		    reg_desc->param_idx >= (u32)feat_csdev->nr_params)
> +			return -EINVAL;
> +		if (offset == TRCEVENTCTL0R &&
> +		    (reg_desc->type & CS_CFG_REG_TYPE_VAL_64BIT))
> +			return -EINVAL;
>  		err = etm4_cfg_map_reg_offset(drvdata, &feat_csdev->regs_csdev[i], offset);
> +		if (err)
> +			return err;
>  	}
> -	return err;
> +
> +	for (i = 0; i < feat_csdev->nr_regs; i++) {
> +		err = etm4_cfg_check_eventctl0_support(&feat_desc->regs_desc[i],
> +						       drvdata->caps.nr_event);
> +		if (err)
> +			return err;
> +	}
> +	return 0;
>  }

Validating EVENTCTL0 here seems redundant, as built-in configs use
fixed values.

For dynamically loaded configs, I still think the ETMv4 driver should
handle resource allocation, validation and register programming in
dedicated functions, such as etm4_pulse_config(). This would avoid the
need for the validation above, which checks EVENTCTL0 alone and is
insufficient for other configs.

Since this patch should not depend on refactoring, I'm happy for it to
be merged:

Reviewed-by: Leo Yan <leo.yan@arm.com>
