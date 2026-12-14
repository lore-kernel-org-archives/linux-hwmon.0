Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260522;
	b=fFRAH5c6ds5vF6IK/PAVOEu36R98wylBh8g4WVgZtbHcqdm6vAWs0KahP1vm2/m0qV2i
	 rAulqFJtZD9Wb5tXonMxSBuYQ1xuk55ihEoEoHv6Kmc3mtPQJ6rzkvoMR0YgPLS9WRraW
	 PmB0ddXD3hTd4pU4yuqVgvZh8CoZKYsCbnPCRLEHl3xCtma7o4GCO0Fw2yqe9UEevqv67
	 YKyt4igAIRVBitXBJbEbLntrLja5vN85ygi6Qr5wYb8Nr6ss34yEwvWEsn5Vb4YbEaMHq
	 A2h+cSy33U7lV5j8443X8f10EGIFwJKnvE6kOmtjJPCJlj0/3MJi6q9PFjQ+Yms6chA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260522;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=3/MqAIDDXHpUz5piptWf1KntoRo4rSpYp6cWmdMeTSg=;
	b=A3IsETvYzrNfE1ajn8y03RJBb1t+5nti2LBRtt0/HM+2BIQiba+D7A5/pkWVxq3jtp6n
	 4ZEpeEUWvDPOZt9yWYLsPAQ97pUR/hX4i0WFi2hmM04Q4tDVZEWg/lH3UNZIoMtEIgRFb
	 vLtjFfDaqFxXbU+5PM/FStV6Ztx/W1bbMdNbFaligEEeuH7wBdoxcPStHHnsTNeW78Ki0
	 T/AFoZTcfHQvJ8sddfp8Cl93vq/YVLfKztnBQSYZmgLsgFh1xGRbL3F7iLtEx+vICfHKn
	 RJV6v4/D0/LPFpFS80YdzBBRECsOVEk7Kco7CKwxA6gGgoLApSRxY0fsvcZlK9/Gxcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xrmf6dTg;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F56D606A31D;
	Mon, 14 Dec 2026 15:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F56D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xrmf6dTg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797260523; x=1828796523;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3/MqAIDDXHpUz5piptWf1KntoRo4rSpYp6cWmdMeTSg=;
  b=Xrmf6dTgAIGjcmperqA2SffHHV1u2xW2PRVimw38rmKLQFMFH3uPDmtk
   DG3v1kifcmKo3I91eMn/4bOzORAJ9dpjpmDx49g7DVJBKp/gkE2T97xuU
   mVSKdU0VAOBDaH3ciIYjg9qkR6evoWeZ07aIWXUN5xVau8bJ9mqGpR4EW
   etFs9SwMc8BLqbb5g964e3YoSQZTOM6PZ+wCe07ZES2PclpbrTbhZRvR6
   N8kBzLuz3itpo6OgUAsmN/FMc8hTq9lBaoEFGvGTeWsOnV5lCke3mmrkQ
   hB7JdooSDkFGZ81y5GXyFviO4PAaLmDj1LNdFE3+Psp5J95BonrETUfNi
   A==;
X-CSE-ConnectionGUID: wvIfTnNISJyPKxFoiJDvxg==
X-CSE-MsgGUID: XwJfyv7+RgKtHX+dUK6TNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6222796"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6222796"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:01:41 -0800
X-CSE-ConnectionGUID: Nhuk8l5dQV2N8yzKXSRw+Q==
X-CSE-MsgGUID: +RGaxmPWRNaGWvPMmtFc3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16476333"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa004.jf.intel.com with ESMTP; 14 Dec 2026 07:01:38 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 29B059B; Mon, 14 Dec 2026 16:01:36 +0100 (CET)
Date: Mon, 14 Dec 2026 16:01:36 +0100
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Dave Hansen <dave.hansen@intel.com>, Aveline Noir <jm5905938@gmail.com>,
	Jean Delvare <jdelvare@suse.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	Asaf Nuri =?utf-8?Q?Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
Subject: Re: [PATCH] MAINTAINERS: Add Aveline Noir as coretemp maintainer
Message-ID: <ayAE0GURvcfXbmrC@black.igk.intel.com>
References: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
 <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net>
 <fdc0d4a1-27f0-4141-867c-b924a8aa2936@intel.com>
 <6e9a4414-49e6-401f-aa13-e2dda0dee936@roeck-us.net>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6e9a4414-49e6-401f-aa13-e2dda0dee936@roeck-us.net>
Organization: Intel Finland Oy - BIC 0357606-4 - Westendinkatu 7, 02160 Espoo

On Fri, Dec 11, 2026 at 07:35:14AM -0800, Guenter Roeck wrote:
> On 12/11/26 07:18, Dave Hansen wrote:
> > On 12/11/26 06:08, Guenter Roeck wrote:
> > > On Fri, Dec 11, 2026 at 10:22:51PM +1100, Aveline Noir wrote:
> > > > The coretemp driver is orphaned. I'd like to volunteer to maintain it
> > > > and share the workload with the hwmon maintainers.
> > > > 
> > > > Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> > > Sure, why not. Applied.
> > > 
> > > Asaf, if you would like to add yourself as maintainer as well,
> > > please feel free to do so.
> > 
> > Not my subsystem, but I was cc'd on this, so I'll offer my opinion.
> > 
> > Aveline, it's great you're contributing and volunteering. We as
> > maintainers need *lots* of help from other humans these days. But the
> > way I'd ideally like this to happen is to see a record of contributions
> > over months or years _followed_ by recognition in the MAINTAINERS file.
> > 
> > A quick git log shows a single contribution from you to the area:
> > 
> > 	 coretemp.c |    9 +++++----
> > 	 1 file changed, 5 insertions(+), 4 deletions(-)
> > 
> > 	commit 19ed1ea2376ae7b3b36b96c0965ec1c918060360
> > 	Author: Aveline Noir <jm5905938@gmail.com>
> > 	Date:   Sat Dec 5 17:12:43 2026 +1100
> > 
> > 	    hwmon: (coretemp) Fix missing sensors with uneven core...
> > 
> > This is a good start, but timed a bit early for a "M:" entry. Maybe
> > starting as a reviewer would be more appropriate.
> 
> In general I would agree, but I am starved. At this point I am willing
> to accept the risk of adding sub-maintainers early and monitoring them
> closely over having to deal with the entire subsystem myself. In a perfect
> world, someone from Intel would maintain this driver.

Indeed, but not everybody is familiar with it.

> They don't, so I'll take what I can get.

What I wanted to say is that having a person in MAINTAINERS database goes
beyond just a help or co-maintainership. For example, it gives some permissions
over Sashiko dashboard. Another example, it gives some right to get some
HW for free (I dunno who is sponsoring that, perhaps LF). I deliberately don't
share much details to avoid any possible abuse of that information, not that
it's hidden too well. So, TL;DR: my point is that having somebody without a
record in MAINTAINERS is a bold step.

-- 
With Best Regards,
Andy Shevchenko


