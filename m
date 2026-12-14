Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276211;
	b=SSQXaE9x9quAmWKcs0C4ecQUEoe6r1jyIGCGCpcWkDdK4Ap/FBl2muwadv49PSIt0YMS
	 acprBkJUge1ugfqw9uXlrHvJMuKC0VB9pz6nvf4zdECniMRG0NCxia8W9DMgXGl62R13i
	 Rxt6zvLpUbT0BHeo0mLOT5j8CnH1H7uMyOdqlme+bU/CxfW00WUnOiAQgngTSxfjE5xDB
	 rZywScLqVJZ0T8r4iqCeVE29IBOXa6p3IZk3xE5tztWMCttvNykcwMWxif8BTDa9vdFUq
	 ayseMOTzvm6R+firXROjOpM85VkDuKzzoIzuA9jDU5iagbYpQ5gSoHKDJLR4hfuz8gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276211;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=h9t4b6zaz096FRryHB4uIitGQo8yJQxVc74jEUU7BMY=;
	b=qjHU9QlphRpglLINfaMEyJA2nb4qB3TWH/BB837uDwOF20lGrxqNt03LXQ6ooavHv83h
	 dykGHdCw+RgZ5T0EcMlEbxa6PbNKswYtv5x6j1/JJ+FxHIWpObteimwiGylss8sMtRXtn
	 BygAZdoIwmpTXUsW79rgaDEo8LKk4qZ8c+K90seSS5aGVyU0RpyhPPp3mIAEja/A2HMI1
	 8t9kHl9n6Kmw9JGmdsQX4fEubPDvZVxeQ/M34yQjEfnZzu0aIQ0uab9UkZrPRdG+4sXtc
	 pk5XArHmnXSRxojgfIg954P1BxEdRP38UJELq2Tx0vh/Ci/iGcU2Mcv8kin8Ch0Q6Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nQS+VkfG;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F37C6606A322;
	Mon, 14 Dec 2026 19:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F37C6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nQS+VkfG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797276211; x=1828812211;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=h9t4b6zaz096FRryHB4uIitGQo8yJQxVc74jEUU7BMY=;
  b=nQS+VkfG5kHWEUc0aiuONROlpaP/bbV5gnyHiLxKm1HzEDuETD+K4pvH
   HfLfX4r4ksg0bjoyD4159gWnKtpgC/Hi/3GXtPlRIXw2BNgVZx2ue+Poo
   l6xtOlEMf97RckjO1yRf5kayoULqbzwtHi22TNxIFAvOtO7RmbpnwBO2K
   O2tW/Iq/gNKQP13ZprbWZzY+DqI+MW9LiWT8zlqs7gqcUJnYcqQyL9tYH
   0TwOk7cFxHcWm7nvOzKC4HpEyU/JoinqD+8v2AUqetrYx0a25H/soGcqk
   E25KwVr265D4D8+J33MqcrYLKKDO02K+e6WQoZIjvnkX5ljoY1CanCP6E
   w==;
X-CSE-ConnectionGUID: LUFGhEs3RuayTLYTggxu0A==
X-CSE-MsgGUID: bXnLtP1cTg+S/jhj4T+Qbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6284815"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6284815"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:23:30 -0800
X-CSE-ConnectionGUID: ArDmtKqGSHmgW3imt1fYvQ==
X-CSE-MsgGUID: DezSRmgER1mSJ5ZxHtwdyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16941748"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:23:28 -0800
Date: Mon, 14 Dec 2026 21:23:26 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Aveline Noir <jm5905938@gmail.com>, dave.hansen@intel.com,
	jdelvare@suse.com, dave.hansen@linux.intel.com,
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	asafbertizlioglu@gmail.com
Subject: Re: [PATCH] MAINTAINERS: Add Aveline Noir as coretemp maintainer
Message-ID: <ayBCLt4dsAIi7HAU@ashevche-desk.local>
References: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
 <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net>
 <fdc0d4a1-27f0-4141-867c-b924a8aa2936@intel.com>
 <6e9a4414-49e6-401f-aa13-e2dda0dee936@roeck-us.net>
 <ayAE0GURvcfXbmrC@black.igk.intel.com>
 <CANOyQmGYR_UVak0be-SRq86n8i_535u77n4ZGAmSKFSz4QaBog@mail.gmail.com>
 <22b42931-a0b8-4535-a5a2-0e694d9fe9ea@roeck-us.net>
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
In-Reply-To: <22b42931-a0b8-4535-a5a2-0e694d9fe9ea@roeck-us.net>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 08:05:19AM -0800, Guenter Roeck wrote:
> On 12/14/26 07:36, Aveline Noir wrote:
> > 
> > > So, TL;DR: my point is that having somebody without a
> > > record in MAINTAINERS is a bold step.
> > 
> > That's a fair point. I've been actively contributing to the MM
> > subsystem for some time. Of course, this doesn't substitute for
> > experience with coretemp, but I hope my existing contributions can
> > provide some context here.
> > 
> > I volunteered to maintain coretemp because it was orphaned and I'd
> > like to help reduce Guenter's workload. I'm certainly happy to have
> > him keep a close eye on my work, as he suggested.
> 
> Oh, I will most definitely do that. Either case, as you may have noticed,
> I suggested to Andy to send an official NACK to your patch. We'll see
> how to proceed if/when he does that.

I'm not in a position to give here Acks or NAKs, not my area of expertise
(inside Intel).

-- 
With Best Regards,
Andy Shevchenko


