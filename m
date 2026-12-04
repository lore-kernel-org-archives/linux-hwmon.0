Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=cflTYhw7P70vm+8pfu1H1ZYiqGGzResyxajIvSXQF+pCjgKd0QEjjgOQjWZZokMistxg
	 LWFbbAd0+o4N0D/2Eew3hJmlcXlVDeDSyePzuviz62R3/314OaUowYhQjdlxVhdk7s4Y7
	 Pq1ZhPqu5jGhXvgUphW0iBEO6PCGmVJoJDr8UYwrJeNrUi7xKrjP0vq5HDRAuGTCZOhHe
	 IglTgC5FLBo7smgFYEKVC/WOYBDxUEanVW/OHn2MUwshhgExFxoX/33kVCt9KO2wQXPkS
	 whzH5sMDd/Q9EHTFBrq9tVMVRQKnlTO3uzBpjVu4Vv++eQAFHouKFlOQq1noKIXcSTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=ybCG6+K3ibhrodyUXCkcI+d3NKeMCyfp2jMOIoLt2Gq1lyVfyg5cLMGrIgmxmKZJDjOC
	 n3EQwJBcxl3n9u+MDDQ+965x/+2Y0N+ZA4ohJxffsrkuXXfPylFtlRhstlQ+Wj+5oS13s
	 6iin6m6fnzq/pb5GSymqLHtnplWLpirz54hHt+jyF3bX4VFKpK0zejdaZ1LWT58RoQZ4o
	 p7QndF5jJXND26S6WfwF4cEHxhKfDtoFHm1dR0rR4AvDpGa5YsQEOQAjqJ9jtehgrRqvW
	 sc9CtOBuan32DaYFsGEMpjT/1jvMo3my6xJcqHG3Wn3SWmGHC/QYETRM0pWZPoiYHNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEF2606A335
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADEF2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so1927577eec.1
        for <linux-hwmon@vger.kernel.org>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=li5XPisHZojKZ3n1NL+I3d3DnIcxNcnl4VkUm6ZZ2d14LAgLpbo4/pyIFh1zy1e68B
         Pbvs7V7be+bHr1JXfvsnsgc3e441gS0zOIfGDcsevoyn98VyYJ2woNw81fWSUwM8vtRC
         rHjg1a57T9bwaOM4GH1lV9Dt+NXMoIbPb4MD2zhUBbd7z24MLON7di8ruPMKpX/j4nMj
         NfNfoDx7BZdviMQSFWNbb6kjD0NCHpKigPDQvKXfO/GUi1aizJGDLVwmMkvQtOatyk+J
         OARnTTTpKWnjiCpvUA4YAbKUeBV2caXA81XV8zNJqzwA3bJRFcBxmVfoKybDq5l77MpO
         +R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=oQirjEbskSxlx8BFhZRquGba1HlZ7BrbUxDPbjnyNom1l0zm/4VlIcbF/lqqa+UFM3
         2xoAwIgPo4jA+BZTIXYoVjpq7MTChtoAnYHE5DyZoRrRLgo4Av/8IMWHlRC3oPXGYu3R
         sE8lZRPo10HinjMiahMGf0giuGmUKEqE4CxJUIKQvpCphYW7Sft+oojLQVCevC7Fn8Sj
         jtbK+e+kdLPIvrqX26BVMtzop6LdltREPQBiJ84GyECOAsgz2PLA+o8BZfZ05Ue+M3xg
         baEY/jY/Crzgd3YQxa5zo+J6T/HsLPHnD/rFy7T9St1DSJqnTBUf3sVffAY2WBtgNabR
         xPvQ==
X-Forwarded-Encrypted: i=1; AL+hErG94TNSYa+6+tzEB3cjVTGJDCaHzH5WhzvPJHswyPTXpOhnKrPhfMw/oxOpu3Yf3awiFPG/KwO3zUZu5Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGie24TRvcO6x9IDfkxkyAetHuUSe4/r+lbFIxvitGktN3PaYJn
	kyTw52HDCyAjLbi/1PHZs8IILazUdUOKA1FCqxIgi2qJ+VBTINeDQ8U=
X-Gm-Gg: AZFdTZdehnQtrlH+tM/7V71g/Bn/iy9+uMXFFnEArFVvimF8CJ9vmmaFcUdiezIdw/3
	d9VFlXaLsSfz3r/Rh+/TNeT7b8SlKCDhwISQFsjTZDADF91I0a6/Scczo7SleMGpSQAi5i37s36
	54EpNys6r9J3D2GrKgYJCW1VbjaVZhsQ1+mDKm+Rp8+GSJXpzI+5HpUSNhibgNHbTzlpULgNmqi
	+sYONT0A80WgonMcO1NNnVOXbZIS2jRdP7buzThVVr1i4oHV60xz21qC0FqSx7Cngcetx1+jwT0
	rG5ntBWaNTkkWNKpIZPp35hdrIEac2PhBHDm4aLpDZ1IUOzhVLfvMZe59OWy85qr55aWVTUQRls
	15w5ErTQ36JjQ4EojQiLL0SZ5+Ex1lewoajxB1c8kkgqse3xcMSiSZcYK7PmKcmYnGZ58/nwn1S
	JskJkAQo3bQgGg3FvC/j+8JP2xmvNYlICwZi/xNL5LkiSDGiYtvHF9NWRW/dT9TIAtdDQVE2iJr
	aO6N6xn859J2PZMKNCNm7uYYHkLSXgpeLXIn7EMsRp2aq+m15piDsZWlbmES3E39xqPrMbfBLMX
	RtVCQCFgxXwOHEErhLrmN+K/S6CF3QF0ar5dn1EfjP0rPP6V19I6nMp5PzbAPQ==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
