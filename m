Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132571;
	b=qxhey4MwG1cUSkfsFHnWHtFWk2Zreqs6Wkm1y8NZZKWRF+Ietzqtcl2gCnJ60NwLxO0V
	 gYgD/wDfs9Xl2fDH5Vb34U14fuXrGLpT2Y6GvAtPrUIxkJ+nq4Gyqoz5him3LGOLh5o64
	 LlfPDHSb++z0GFaxa8zv/LbDZmabKWz6sIZMPz8FvLMBLHdY1+Ye4zeel8waOM7Pz/9KC
	 zu6ia/uTqjxttc8MCqSsvGTnZXAeVvLOnRLghJ1W8PaQZdTXDtTJH64rntva2KnvJ4fQm
	 WgMwT1WTpJVqMvbXLudbL+zLmwIUupk2idO1JaL6V2OGaGTRTVShHvS025Fl2zKW21A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132571;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cZM5+3bweoy3x0T6XC0D94fp9rlQvx6TRY4yz+Vtr1w=;
	b=lnD/Y5gCEturnrVU73YxIKxvuArqnk7As43gWMFsjHoD53TrBzZUXDVMg2OgJztKLf19
	 8HFZ5ZQa/aKjWVExPmLRK1gSqpOfPqEG5qIx1t5Q/2xynhEe51mJ7iK0GZIbCe490CyeQ
	 RoK/cxxzXsnfCQ0bQMqx9JOQkS8bSMUXry0cae1Zqd0YUt79R91suQevqupQoJvmAUyIM
	 oHSjVhpS5TCu6Kl4c9XxtFRyyoQzS2IvGi5J+v0GD0faxq3EXd628+JCoUCAiJQBKz8S4
	 29CjBYn+KRCiMTwGNSn9vcpMlBoWoumxXGmGPcnJQpaVpcwuOqojIr4g5XWYPphDJZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Snh2EIEp;
	arc=none smtp.remote-ip=91.218.175.24
Received: from mta0.migadu.com (out-24.mta0.migadu.com [91.218.175.24])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A03606A333
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 13:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A03606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Snh2EIEp
X-Envelope-To: linux-hwmon@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lUuLkuE0jQjqiJx9dzztjsLvEFJYoX8EOpB4iHl419g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796132568; v=1; x=1796737368;
 b=Snh2EIEpPK5IKiG21Upe1rT+CqBe2aE2hCn2VlT9T4I2WxdlfpMLE5bopjg6aB0Y51aW8jFo
 pph0Gc+WO/w13jPSEJ/DxBI26qn99jZ49ukyJDouYSEe2fDuwZXUDuE/8oNguOxnksEE7l9ymD7
 ep434FZUux0A7q0QIAYz1R24=
X-Envelope-To: linux-hwmon@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 455ae7c41d332bef;
	Tue, 01 Dec 2026 13:42:47 +0000
X-Mizu-Trace-ID: 455ae7c41d332bef
X-Migadu-Flow: FLOW_OUT
Date: Tue, 1 Dec 2026 21:42:39 +0800
From: Peng Fan <peng.fan@linux.dev>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Mark Brown <broonie@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org,
	Xu Yilun <yilun.xu@intel.com>
Subject: Re: [PATCH 0/2] regmap: Fix bus context frees on init failure
Message-ID: <aw7Oz_PKMcZFz8wq@fedora>
References: <20261130-regmap-devm-ctx-v1-0-cfabbeaadee8@gmail.com>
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
In-Reply-To: <20261130-regmap-devm-ctx-v1-0-cfabbeaadee8@gmail.com>

On Mon, Nov 30, 2026 at 08:21:20PM +0000, Arun Iyengar wrote:
>Since b1ef855c6260, a failing __devm_regmap_init() can free the bus
>context, so spi-avmm and sch56xx free it twice. Patch 1 restores the
>old behaviour. Patch 2 fixes the mmio context leak on init failure.
>
>Tested with failslab on an Orange Pi 5 (devm mmio regmap): kmemleak
>finds the mmio leak, and with patch 2 alone KASAN reports the double
>free. With both patches, no reports. spi-avmm and sch56xx were not run.
>
>Developed with Claude (Anthropic), which wrote the code and the commit
>messages. I reviewed every change.
>
>---
>Arun Iyengar (2):
>      regmap: Don't free the bus context when devm init fails
>      regmap: mmio: Free the context if regmap init fails
>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
