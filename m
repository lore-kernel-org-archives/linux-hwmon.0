Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499433;
	b=bjwsghiPXf9kPOFFHzZpZDH3Sv/gNkd3cFz4terl1d4UunJC32BCdA4GAPfw0OyZMQ2+
	 KujH79OKQ5C3AvrsLuBd+9IAJWXWlkte+kRgX0/JP5la0Kvg0Kke8bsK4zpAZnuSRBzlE
	 KjwNiiKma+7VRJp8/kPRhx1tOyXbmX+1YffeokWdntNTM84oc6YockeWNtOkUjbxBgaty
	 FlOmsaqMf/9pOnXVWyCcC/Bnb+1oVfZ2HRsKlsvvfE7MGxoz4PPanVH76+E/coCWaOrFI
	 u3lLeAW+jew9p59asoV52nldIp3e3axgXvzjnDZxHQ84zLuzV6MNAzzFA5TeUtTS0gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499433;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=pSRJs2iVT704FwpKb6mrhPLbQcNqMXCgXvLh74Nf4mY=;
	b=5bU0xKAJ+nQ/d0sf18t6TPI0r9xwZT8GwHOQafUTaFfYP+0p3ksOxTYVJTte+yUK0631
	 aM9V7GslPU8g0buRxGUEgrUHFXds7uJ7tnRHuxupUlADi0zaf3bY5wcVdsvXei8EfsSs7
	 FHrgQKj0LQZg6RIF9kzezEgJrgwrNHkD87lWNRSOAkYPXX0L+EOI9p8TckkoJe4+Ts6ce
	 DMA2Ltyes8KUo0qFZt1B0K3WG3Ou6L0IXYCLJfmjay/Hd31ia2fXoEFMqqbXUCWTYuysy
	 56FHbPW/kusla0X17HOoKOJQJwsA48GWavbr2qJyMpVH4r3WifqozbZxve/hUBKDo6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=MEudq2np;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA7A606A31F
	for <linux-hwmon@vger.kernel.org>; Sat,  5 Dec 2026 19:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=MEudq2np
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id Zv4CxwhjIRiNxZvZDx6IHh; Sat, 05 Dec 2026 19:37:07 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZvZDxDuZWYsqSZvZDxSUTj; Sat, 05 Dec 2026 19:37:07 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b1467e3
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=UqCG9HQmAAAA:8
 a=PuPtyRGyKLQSZC3TfrYA:9 a=CjuIK1q_8ugA:10 a=Kzw2ibXTn4KUc_je-_D-:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=pSRJs2iVT704FwpKb6mrhPLbQcNqMXCgXvLh74Nf4mY=; b=MEudq2np2O0ZyIu9600TeQqs/R
	qYnyOc97HM49931QORFOkPGg+Kob4irWAXoXBKXVm3KRvO+mvVXcMS9M2ymeAE0oXD1N8UcB3e3Oe
	61BKTlEREjxqQxNlxxEfzUeRKO3ihnjbmPE4PDKyQ+fYgFh26vlH5URb0VICugIT48jIM0N1HBGU3
	zAftZKIWDET10S39jvJmPu2nkvRNu1wbhBJr651yfwtBah7dopY5YcEWjZfPrBA3KgiWhBrbsvpQY
	f6G6Kgvv9HjTBFhPo0jV7yrvELVk67ioHk6YzyqDNKpOhKRIx2UzIYOF/tmdTw5Sl+mSbnJys7rGs
	30pra1EA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:48120 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZvZC-00000001Qy5-3ClA;
	Sun, 06 Dec 2026 01:07:06 +0530
Date: Sat, 5 Dec 2026 11:37:05 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-input@vger.kernel.org
Subject: Re: [PATCH] hwmon: Add Razer PWM PC Fan Controller driver
Message-ID: <574b68aa-14b0-4b52-bfc6-6a3e10244288@roeck-us.net>
References: <SN1PR12MB25286AB7CB896D4B92FD8914A5492@SN1PR12MB2528.namprd12.prod.outlook.com>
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
In-Reply-To: <SN1PR12MB25286AB7CB896D4B92FD8914A5492@SN1PR12MB2528.namprd12.prod.outlook.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZvZC-00000001Qy5-3ClA
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:48120
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfO2ZvFEiR498YkJL96XfCGPNIzwX85bdLHr6vzui1yn2lwyv6VeTYpNHcFOnwo5gIM9W6gY3yhoOeEPKYUjes+dPJwYdrejOtpkkWMDsju5y4nJlwDVB
 IWQHhPF6nW7ThwJAETLkbFKfE7Uo/c4OZDUSp9hPUE2wIZK4Iqd1HnNHQIU6Zuc/Zsf3JrS4PpIRLrOd1wrVJ9rI3GL7Zi3FwkN5vPSKC4Q9Di2EREljIH9N

On Sat, Dec 05, 2026 at 01:13:36PM -0600, Victor Chernyakin wrote:
> This is a USB fan controller (VID 0x1532, PID 0x0F3C) that supports
> up to 8 connected fans. The driver exposes their RPM readings and allows
> setting their PWM duty cycles.
> 
> The controller can report which of its ports actually have fans connected,
> and whether those fans are 3-wire or 4-wire. The driver uses this
> information to limit the exposed sysfs attributes to meaningful ones.
> 
> Although the controller supports hotplugging fans (it can generate an event
> when this happens), I've chosen to not implement this in the driver,
> because it seems like a big headache (manually tracking and dynamically
> adding/removing all those sysfs files) for little gain (is anyone actually
> hotplugging their fans?). Instead the driver just queries which fans are
> present once at startup and goes with that.
> 
> Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>
> ---
> 
> I've included two nonstandard sysfs files that expose the controller's
> firmware version and serial number. I know the contributing guidelines
> discourage nonstandard attributes, but this seems like a reasonable use,
> for this kind of extra info? If not I can remove them.
> 

Please use debugfs for such attributes.

> Tested by manually poking sysfs attributes, and in CoolerControl.

Not an actual review, but this is what checkpatch reports.

CHECK: Please use a blank line after function/struct/union/enum declarations
#404: FILE: drivers/hwmon/razer_pwm_pc_fan_controller.c:103:
+};
+static_assert(sizeof(struct razer_pwm_report) == 90);

--> Add empty line

WARNING: msleep < 20ms can sleep for up to 20ms; see function description of msleep().
#451: FILE: drivers/hwmon/razer_pwm_pc_fan_controller.c:150:
+		msleep(10); /* Synapse seems to use approximately this delay. */

--> Use fsleep().

Let's wait and see what Sashiko has to say.

Thanks,
Guenter
