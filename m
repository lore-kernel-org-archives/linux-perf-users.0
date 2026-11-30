Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060854;
	b=BQXt2oQoNxeU1xbD9a1VXOKv7d2+hxiYs9tlImWPCKvZKvXzPDnn0sk6WQjcYMjJMg+l
	 iiEPiw7Xr3OQaGLyI1TNdz8XcfjjCEGhPwdRH6Xa0keh+GKc5bK16/uWs2HdXQlWIqBKH
	 3/1uyzMeZbwzzbWCl57b4E4xIB3Pvbp2FpxA6zkICA10Tfp4kiupXhgRLfqFn1YoO3auT
	 1as3BG+69ck6gbWrk87YMGLpm7gWOgtqDSZoSgpQRyMGiQF4wZGQJW3jiEOLW4q+M/KE6
	 28DQuxYQgGiKDhDsbnm7OrNGK8Sy4Owjkp0TTsm3N09U97jNWOtj/xVUircvQmQxntQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060854;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=oHRvMrklMG5vgEN5kbTwKVbdEQQBMlsgmFZnD5b7UIo=;
	b=ossCch7VPtYvY6CyaMYgPCbtxtXbiiqjRNZ/lDU4qqcLWTQmZILFDYOOkLRlBQeAG48+
	 oTdXgh4e7CNCgkqZwADA/JHfqs0rM1GNWCNVWm/Yl+yUUtXRQc7sO+8YbQrvM9zn5tcme
	 7DW4+F439Px3jtBbyULSGQD5/7jrKhPl8pub4Lqdh1dCPuafa12ApVvXyPwTU+PYd6sQe
	 ct5nclU/aPa3rGqD2Nb0zBmPYbmLJOO1mf+aqZbhHFAXaW0Q+wJ1L23OdMFRonh9nkovi
	 LJclKoOR4lHnJWShz05lbBybLsBvLCeszwA31I5w9DYCOyIHT0dcvw0aeV1wyvT8d9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SorwG6Vb;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15B78606A31C;
	Mon, 30 Nov 2026 17:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B78606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SorwG6Vb
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0E2EF1516;
	Mon, 30 Nov 2026 09:47:30 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7801B3F86F;
	Mon, 30 Nov 2026 09:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796060852; bh=72/gzmpVp4EqDP9JjvG4c3fLNFV2MOLyX0hxYuKECes=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=SorwG6VbcaiCM2BvqDiB4LQMCiU6OLaflY42xIGOxh8iAueH8+PaJy3R8vJ/fZRMA
	 FdBgjyg5SK4gSxtR7X60cUjsp0dSTq9m973pvSrpvulDmVFjxzKW0VP1JMHDGNtWzL
	 7otCgKHt3+PRBkWPEP3GwxiclIMITOrE1DRQjJHE=
Date: Mon, 30 Nov 2026 17:47:28 +0000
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
Subject: Re: [PATCH v6 3/4] coresight: perf: Filter sources lacking the
 selected configuration
Message-ID: <20261130174728.GN861809@e132581.arm.com>
References: <cover.1795196854.git.aaupov@fb.com>
 <7ba910406fc81e09d31e9c6f3909012b9b85bf22.1795196854.git.aaupov@fb.com>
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
In-Reply-To: <7ba910406fc81e09d31e9c6f3909012b9b85bf22.1795196854.git.aaupov@fb.com>

On Fri, Nov 20, 2026 at 10:54:33AM -0800, Amir Ayupov wrote:

[...]

> diff --git a/drivers/hwtracing/coresight/coresight-etm-perf.c b/drivers/hwtracing/coresight/coresight-etm-perf.c
> index 09b21a711a8764..2d64c3314c0bad 100644
> --- a/drivers/hwtracing/coresight/coresight-etm-perf.c
> +++ b/drivers/hwtracing/coresight/coresight-etm-perf.c
> @@ -350,6 +350,7 @@ etm_event_build_path(struct perf_event *event, int cpu,
>  {
>  	struct coresight_path *path = NULL;
>  	struct coresight_device *source, *sink;
> +	u32 cfg_hash = ATTR_CFG_GET_FLD(&event->attr, configid);
>  	int ret;
>  
>  	source = coresight_get_percpu_source_ref(cpu);
> @@ -361,6 +362,9 @@ etm_event_build_path(struct perf_event *event, int cpu,
>  	if (!source)
>  		return NULL;
>  
> +	if (cfg_hash && !cscfg_csdev_can_activate_config(source, cfg_hash))
> +		goto out;

Can we reuse cscfg_csdev_enable_active_config() for the check?

@@ -535,7 +533,7 @@ static void cscfg_set_configs_available(struct cscfg_config_desc **config_descs)
 
        if (config_descs) {
                for (i = 0; config_descs[i]; i++)
-                       config_descs[i]->available = true;
+                       smp_store_release(&config_descs[i]->available, true);
        }
 }
 
@@ -1119,8 +1117,16 @@ int cscfg_csdev_enable_active_config(struct coresight_device *csdev,
        raw_spin_lock_irqsave(&csdev->cscfg_csdev_lock, flags);
        list_for_each_entry(config_csdev_item, &csdev->config_csdev_list, node) {
                config_desc = config_csdev_item->config_desc;
-               if (((unsigned long)config_desc->event_ea->var == cfg_hash) &&
-                               cscfg_config_desc_get(config_desc)) {
+               if ((unsigned long)config_desc->event_ea->var != cfg_hash)
+                       continue;
+
+               /* Pairs with cscfg_set_configs_available() after loading */
+               if (!smp_load_acquire(&config_desc->available)) {
+                       err = -EBUSY;
+                       break;
+               }
+
+               if (cscfg_config_desc_get(config_desc)) {
                        config_csdev_active = config_csdev_item;
                        csdev->active_cscfg_ctxt = (void *)config_csdev_active;
                        break;

Please see whole change suggest by AI: https://termbin.com/fjkw3 (it
also tries to fix a race condition).

@Mike, does this seem feasible to you? I'd prefer not to introduce new
interfaces here.
