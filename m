Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810607;
	b=guo/oSodPz+ZbYe3UKfIliyeyAzcxpQt5N4z//oD9+KA3ynH4SkM356V/PRvHAAsroPz
	 Eqsm5MwxhBtc5A7Icm2y7tAVF5JjsiTGAI7J2dOCiuKUbrJ3hdDzTlC3BRRzQRd1zuZNn
	 wTiVp0T/8yCKf5V/XUjQe/1xCb52oYEY1F60O4bqrnCXMf3kX89+Utjm5BpJocWrPH1Mr
	 tBZlWJwqbHAYt6HNgeXYmqiEShpkOiRAqwdk+UQ8oTHDOgwkb0Ia8GP5KU3bv9SZrqhQq
	 pP8nxLE93pBcRNItbcUUHGVhGLIEm4VVy0He3VkRQLdV2N1RT8O0P3l3aLMhkb4O8RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810607;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Pre-Result:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Rspamd-Pre-Result:X-Rspamd-Action;
	bh=0g38A/EBOTCVfqw4EhzJ/oc+up7ULWwRGm6syXKxahE=;
	b=C071HaLRaN4/tv5VUnzpqGPjpY2R8Ta8t83txJmT/IXhoi/29H7OwTsJFfM8NKms+czS
	 wgKEV6E8+DkS9yWcLfHkFuYPzfxrLbs6jne4a6RMoQP8T7w6i8hGWArG2+L2JE1bWzoy4
	 u7unNKt68OMhjUxWhH7/Jnz88WthBzyn/VuXvm1GHmDlu3/rszdVc4Ll2FWeepSBR082n
	 Xy74yBLfG21LOlWF57nizmrhrQKzAYXPzLnbzp4xXkdqo4IhJ+mzWh/OFqNCEHDxreIog
	 uSCnZ14AECvi1mlCDQ+cPPhQ6dLKzbEjBSmlkhy6So9d7nWT2e1OESuTfr45xar455A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF11606A32F;
	Wed,  9 Dec 2026 10:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF11606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D781A1FF42;
	Wed,  9 Dec 2026 10:03:24 +0000 (UTC)
Authentication-Results: smtp-out2.suse.de;
	none
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DA7FB134AB;
	Wed,  9 Dec 2026 10:03:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id R1LnKmsnGWuycQAAD6G6ig
	(envelope-from <svarbanov@suse.de>); Wed, 09 Dec 2026 10:03:23 +0000
Message-ID: <9df1cbb1-0fb2-4d4c-b243-d761173d7419@suse.de>
Date: Wed, 9 Dec 2026 12:03:23 +0200
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] Add Raspberry Pi's RP1 ADC
To: Cheng-Yang Chou <yphbchou0911@gmail.com>,
 Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org,
 Jean Delvare <jdelvare@suse.com>, Guenter Roeck <linux@roeck-us.net>,
 Rob Herring <robh@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
 Stefan Wahren <wahrenst@gmx.net>, Saenz Julienne <nsaenz@kernel.org>,
 Andrea della Porta <andrea.porta@suse.com>,
 Phil Elwell <phil@raspberrypi.com>, Jonathan Bell
 <jonathan@raspberrypi.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>
References: <20250925000416.2408457-1-svarbanov@suse.de>
 <20261208222326.Gc84b@cchengyang.duckdns.org>
Content-Language: en-US
From: Stanimir Varbanov <svarbanov@suse.de>
In-Reply-To: <20261208222326.Gc84b@cchengyang.duckdns.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-4.00 / 50.00];
	REPLY(-4.00)[];
	TAGGED_RCPT(0.00)[dt]
X-Spam-Flag: NO
X-Spam-Score: -4.00
X-Spam-Level: 
X-Rspamd-Queue-Id: D781A1FF42
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Action: no action

Hi,

On 12/8/26 4:31 PM, Cheng-Yang Chou wrote:
> Hi Stanimir,
> 
> On Thu, Sep 25, 2025 at 03:04:12AM +0300, Stanimir Varbanov wrote:
>> Hello,
>>
>> The following patch-set is adding support for RP1 ADC driver,
>> and enable it for RPi5.
>>
>> Comments are welcome!
>>
>> regards,
>> ~Stan
> 
> Are you still working on a v2 of this series? If not, would you mind
> if I picked it up? I happen to have a RPi 5, and have a v2 that
> addresses Guenter's and Conor's comments on v1 and rebases these them,
> and I would keep you as the author of the patches.
> 
> The v2 also adds a MAINTAINERS entry for the driver and the binding,
> with both of us as maintainers. Is that OK with you? If you would
> rather not be listed, that's fine too, thanks.

Yes, I'm fine. Please take over the patch-set.

